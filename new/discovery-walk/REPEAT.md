# Discovery cost, reuse and handoff

[Raw receipts](ledger) · [Accounting code](bill.py) · [Totals](bill.json) · [Resource wrapper](../discovery-free/charge.py) · [Plans](deployment/plans.json)

## Measurements

The figures sum job wall durations and child CPU seconds. Peak is the largest child maximum RSS in KiB, so it excludes aggregate memory of concurrent jobs. Durations can overlap. These are measurements on a prepared host, with up to four OpenMP threads in the main enumerations.

| Work | Job seconds | CPU seconds | Peak KiB |
|---|---:|---:|---:|
| Open discovery including compilation and 50-pair census | 24.596 | 61.689 | 402,480 |
| Independent short-walk check | 5.069 | 12.566 | 224,792 |
| Additional set-return search including length 16 for sign correction | 40.895 | 143.643 | 240,952 |
| Additional signed join and successful correction | 31.609 | 35.261 | 1,323,632 |
| Plan compilation and native tests | 14.748 | 14.738 | 544,632 |
| **All 16 initial jobs including exploration, Lean attempts and plot** | **133.473** | **284.501** | **1,323,632** |
| Separate replay from GitHub | 118.214 | 265.221 | 1,323,636 |
| **All 17 receipts** | **251.687** | **549.722** | **1,323,636** |

The first five rows are subsets of the initial jobs. The ledger also includes the three preliminary probes, an initial sign correction run, plotting and a failed Lean tactic attempt followed by the checked proof. The exploratory search incorrectly excluded immediate reversals for a lower bound. A detour can expose new information even when it restores a chart. The complete search permits those detours. The signed search also permits unchanged chart sets. No lower bound depends on the preliminary probe.

The [remote receipt](ledger/remote.json) covers a clean detached checkout of [a4e9dbfa](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a4e9dbfa16731699e5412649a033ab11e182ad53/new/discovery-walk) running the complete verification script with the prepared engines. All 73 original file hashes and regenerated outputs agreed and the checkout remained clean. The plot, final receipt, totals and documentation are packaged separately. The [manifest](SHA256SUMS) includes them.

These totals exclude earlier work on the bank, the global minimum and the panel classification, the [historical cold build](../discovery-cost/cold.json) of 250.509 seconds, tool installation, network transfers, exploratory shell inspections, design, model inference, editing and publication. Those costs are additional. There is no claim of a complete elapsed development bill or of a measured device speedup.

## Paying for acquisition

For turn price t and reading price r, the open minimum is min(9t + 40r, 12t + 38r). Take two extra readings when 3t > 2r. For exact signed return, use min(12t + 48r, 14t + 40r, 18t + 38r). The intermediate set-return plan at 14 turns and 39 readings matters only for constrained budgets among these positive linear prices.

At equal width the separate-start baseline charges 55 turns. Sharing a turn across the ten readers saves 43 turns (78.18%) for open use, 40 for set return or 37 for exact restoration. This comparison values a frame move like a single-reader move. If frame moves cost f and the earlier turns cost t, with extra per-use overhead h for control, tracking, decoding and any reset, the open saving per use is 55t − 12f − h. With one-time preparation cost C in common units and positive saving S, reuse pays strictly after floor(C/S)+1 uses. For zero or negative saving it never pays. Open reuse must include any actual repositioning cost. No actuator latency, energy or scalar read price was measured.

With the actor table and initial frame known, a packed fixed program needs three bits per actor and ten bits per stop mask, including the start. That encoding takes 166 bits for the open 12-turn plan and 244 for signed 18. A general string of 38 ternary readings fits in 61 bits. The identified bank index fits in 13. These are logical payloads. The JSON includes explicit frames for audit. Runtime sign handling, program counters, code and any decoder tables add storage and time.

## Cross-session handoff

* Geometry and native engine work can reuse [Movement.obl](deployment/Movement.obl), [the signed table](signed_table.py) and the [negative controls](EXECUTION.md). A simultaneous state and reader motion preserves the original record indefinitely.
* Acquisition work can load [plans.json](deployment/plans.json). Keep the state stable, read the designated zero-based slots and apply the signed correction. Choose the return contract before comparing costs.
* Proof and paper work should cite the [independent traversal](RECHECK.md) for the short open walks, [set join](HOME.md) and [signed join](SIGNED.md) for the two closure conditions. The search uses standard hitting set, disjoint packing bounds, bit sets and meet-in-the-middle. The specific exact tradeoffs and executable witnesses are the result. No general complexity improvement or priority claim follows.
* For fixed readers observing an actively evolving state, derive the pullback of every prefix in the correct order and price a different traversal. For feedback, a node must carry the surviving answer fibre as well as the current frame. A single fixed walk cannot certify the optimum of that decision tree. The 38-reading lower bound concerns fixed panels only.

## Publication trail

The isolated branch is `research/force-discovery-d92abba`. Its successive checkpoints are `a7035a92` (open), `330be744` (independent check and set return), `66b26625` (signed restoration), `9ab9d3d7` (native, Lean and programs), and `a4e9dbfa` (replay). The final package records the replay and adds the illustration.

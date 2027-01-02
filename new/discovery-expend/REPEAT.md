# Discovery, deployment and cross-session handoff

[All receipts](ledger) · [Totals](bill.json) · [Aggregation](bill.py) · [Measurement code](../discovery-free/charge.py)

## What is charged

These are sums of child process durations, including startup and compilation within each job. Maximum child RSS is reported in KiB. This is neither aggregate memory across all concurrent processes nor a measurement of device energy. The successful pipeline and synthesis rows below are subsets, so they should not be added twice.

| Work | Job seconds | CPU seconds | Peak KiB |
|---|---:|---:|---:|
| Free reads with six-turn cap | 1.537 | 1.537 | 231,756 |
| Horizon relaxation | 2.343 | 2.340 | 231,568 |
| Direct signed scalar check | 4.146 | 4.143 | 234,416 |
| Signed movement distribution frontier | 20.322 | 20.292 | 1,294,880 |
| Construct four efficient programs | 6.905 | 6.897 | 316,584 |
| Input, direct check, movement distributions, construction and path audits | 32.297 | 32.257 | 1,294,880 |
| Four native compilations, signed replays and controls | 20.474 | 20.470 | 111,916 |
| Minimum reading distribution | 1.979 | 2.391 | 66,412 |
| Price selector | 1.068 | 1.069 | 106,036 |
| Lean | 1.330 | 1.149 | 298,476 |
| **Successful 14-job pipeline with port, root and free-plan checks** | **67.743** | **67.924** | **1,294,880** |
| **All 21 initial jobs** | **85.226** | **80.881** | **1,294,880** |
| Separate GitHub replay | 58.769 | 59.126 | 1,294,956 |
| **All 22 receipts** | **143.995** | **140.007** | **1,294,956** |

The initial bill includes an eight-level projection that still left an unresolved tail, the count-only relaxation and sign probe, igraph installation, an extra histogram run and plotting. The first native call failed because its scratch working directory lacked the repository reference. The replay supplies the actual checkout to git show and keeps the failed cost. The earlier [cold engine build](../discovery-cost/cold.json) took 250.509 seconds separately. This pass reuses the verified engines. Earlier proofs, general toolchain setup, source transfer, authoring, analysis, model inference, exploratory shell inspection and publication are outside these receipts. The total is a measured computational bill, with those additional costs unpriced.

The [remote receipt](ledger/remote.json) covers a separate clean checkout of [c8c75ee0](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c8c75ee0809dc07d59f5b84fa07fd00436904f7d/new/discovery-expend), verifying all 323 then-published hashes and regenerating the proof artifacts with prepared engines. The final package adds receipts, updated accounting, documentation and separately replayed figures.

## Preparation and amortization

The four serialized Boolean networks require 61,047, 64,965, 65,002 and 64,647 bytes respectively in JSON. Only one need be installed. The largest uses a 27-tick history plus clock, hit count, live reader state and signed transcript. Each callback still requires actuation or measurement. The archives include signed coefficients, test fixtures and exhaustive replays for audit. They are not needed as an online hint. Recovering the historical index from an answer transcript incurs separate storage or computation. The raw tree is another deployment option.

Against the fixed 38-read, 12-turn baseline, for linear physical times r and t and additional online overhead h, A or B saves S = 26.5r + (1222/135)t − h on average. Incremental preparation C pays strictly after floor(C/S)+1 uses if S is positive. Against the previous joint policy **no positive mean acquisition saving** exists at those prices, so rediscovering the bound cannot repay itself that way. Switching A to B saves 64(a−b)/4320 on average for incremental fifth and sixth turn prices a and b, before control overhead. A changed cost model can have value even at fixed mean turn count. The prior [paired CPU benchmark](../discovery-feedback/REPEAT.md) covered a different implementation. No online speedup or actual device latency was measured in this pass.

## What comes from the foundations

The [register and foundation sources](../discovery-uniform/sources/Register.md), [historical turn and force recovery](../discovery-recursion/ROOTS.md) and [case reconstruction](../discovery-37/AUDIT.md) supply the comparison, charge, other, signed turn and equal-record obstruction. Cases acquire distinct signs on a common support. Failing to retain the answer on even one fibre invalidates a proposed policy. The finite Core, derive and change generate and execute the feedback decisions for the selected physical histories. The native price selector checks which commitments to a program follow from observable comparative costs.

The ten case masks, exact identity demand, stable object, uniform prior, individual signed coefficient access, eight actors, simultaneous frame operation and open endpoint are explicit inputs. The Bellman search, antichain pruning, colored graph representation, indexing and price conventions are research choices. This is an instance theorem. Decision trees, dynamic programming, Pareto pruning and graph isomorphism are standard methods. See [background and scope](../discovery-recursion/STATE.md) for geometry and measurement distinctions. No general complexity separation, novelty priority or experimental physical advantage follows.

## Handoff

* Acquisition planning can use [A through D](SYNTHESIS.md) and the [tie-preserving selector](PRICES.md). Keep the chosen contract and marginal prices attached to the plan.
* Proof review can compare [full signed enumeration](raw.cpp), [tail sets](tails.cpp), [compressed recurrence](horizon.cpp) and the separate [histogram game](rigidity.py). The Lean file covers structural rules and arithmetic. It does not certify the entire enumeration.
* The remaining boundary is a **different cost functional**. A deadline on total readings plus turns for each individual object, a nonuniform prior, a nonlinear penalty on reading counts outside the minimum mean, moving the hidden state or requiring return would need additional state or a different order relation. Separate maxima alone do not settle the minimax sum. The count-only probe does not prove a stochastic reading bound away from equality.

Checkpoints on research/force-discovery-d92abba are 53e0b72a for the unrestricted lower bound, 4345eb0d for the signed calculation, 68a290c5 for the movement frontier, 5494c0af for simultaneous synthesis, a5135f3c for histogram rigidity and native controllers, and c8c75ee0 for price repair, Lean and replay. The final package records verification and the figure.

# Discovery charge and handoff

[Individual receipts](ledger) · [Computed totals](bill.json) · [Aggregation](bill.py) · [Resource wrapper](../discovery-free/charge.py)

## Measured computational work

These are sums of job durations on the prepared host and user plus system CPU time. Peak denotes the largest child maximum RSS in KiB. It is not a sum across simultaneous processes. Compilation in the timed scripts is included. The six menu search jobs and other individual rows are subsets of the successful pipeline.

| Work | Job seconds | CPU seconds | Peak KiB |
|---|---:|---:|---:|
| Historical judgments | 6.410 | 6.413 | 484,604 |
| Forced-hit relaxation with C++ build | 1.815 | 1.815 | 243,532 |
| Independent signed table with C++ build | 2.467 | 2.465 | 241,060 |
| Menu and policy searches | 7.255 | 7.256 | 74,644 |
| First 20 complete signed policy replays | 3.919 | 3.917 | 31,140 |
| 38 additional activation-constrained replays | 7.763 | 7.763 | 30,064 |
| Successful Lean build and checks | 2.297 | 2.303 | 299,036 |
| Native obstruction checks | 1.234 | 1.235 | 223,296 |
| Native compilation and replay of three clocks | 34.526 | 34.508 | 491,276 |
| **18-job successful pipeline including reconstruction and exposure probes** | **68.550** | **68.535** | **491,276** |
| **All 25 initial jobs** | **75.547** | **76.090** | **491,276** |
| Separate remote replay | 66.389 | 66.342 | 491,144 |
| **All 26 receipts** | **141.937** | **142.431** | **491,276** |

The initial ledger also charges the partial prefix, individual reachability and shared suffix probes, two failed Lean attempts and both figure renders. The first Lean run used unavailable unqualified minimum lemmas. The second rewrote the wrong multiplication. Both were corrected and the final axiom log checked. An earlier [historical engine build](../discovery-cost/cold.json) took 250.509 seconds separately. The ledger excludes earlier research, toolchain preparation, model inference, writing, unmetered shell inspection, network and publication. These are measured jobs only. No physical energy or actuator latency was measured.

The [remote receipt](ledger/remote.json) covers the complete [verification script](verify.sh) in a clean detached GitHub checkout of [9912b187](https://github.com/WILLxORxBILLY/obelisk-everything/tree/9912b1874971a06abdc8f82164651670e1865543/new/discovery-joint). All 257 then-listed hashes matched and deterministic outputs were regenerated with the prepared engines. Final packaging adds this receipt, the figure, documentation and updated ledger.

## Runtime and amortization

The [clock implementations](CHECKS.md) retain up to 25 tick bits, a hit count, clock, signed record and frame in addition to the network. The specialized controllers for the original, 14 and 71 menus use 14,939,184, 12,711,008 and 12,998,688 Boolean node evaluations across all 4,320 cases. These include 5,822,784, 4,968,960 and 5,076,128 changes. This excludes actual data acquisition, callback overhead and converting transcripts to historical labels. These networks demonstrate executability. Their implementation cost is not minimized.

An installation of grade 14 can be specified by other(other(p1,p2),p3), with zero-based basis ports. This charges two fusions to construct that expression. The frame move is a separate action. A machine restricted to the original eight moves is still subject to the 25 bound even if a software description of an additional profile is available.

For linear costs with u ≥ t, the guaranteed worst-case budget improves by max(0,2t−u) per use of the identification procedure for a qualifying menu. If extra worst-case control and reset overhead is h, the budget saving is S = max(0,2t−u)−h. An additional setup cost C in the same units is recovered in the worst-case provisioning comparison after floor(C/S)+1 objects when S is positive. This is not an average speedup. Uniform average charges must use the actual histograms for the chosen plans. For example the fresh original clock sums to 22,208 turns and the grade-14 clock to 18,432 including 576 premium calls. At equal reading prices this comparison saves (3,776t−576(u−t))/4,320 per object before control overhead. The earlier [mean-optimal controller](../discovery-expend/README.md) needs only 12,736 total ordinary turns. The 24-operation design solves a different objective and does not establish a better mean.

## Inputs and proof boundary

The [32-word register](../discovery-uniform/sources/Register.md), [Dec 21 and algorithm recovery](../discovery-recursion/ROOTS.md) and [signed bank reconstruction](../discovery-37/AUDIT.md) supply the historical language and cases. Comparison, other, charge and turn generate the geometry. Force checks that equal observations cannot hide incompatible identities. The native finite Core, covers, derive and change compile the clock from previous hits. The ten cases, exact feedback access, identity demand, stationary unknown, open endpoint, actor menu and prices are model inputs. The new adversary, relative-coordinate diagnostic, search order, state representation, budgets and solver are supplied proof and engineering methods. The unit-price ninth actor is an explicit counterfactual. Standard decision-tree adversaries, finite vector spaces and search are used. This is a repository-relative result for this exact bank, without a general complexity or literature priority claim.

## Cross-session handoff

* Proof reviewers can start with [TWO.md](TWO.md) and [ADVERSARY.md](ADVERSARY.md), then inspect [the native twins](force/twins.json) and [the Lean instance](evidence/Joint.lean). Preserve the distinction between membership forced by earlier misses and mere availability of a nonzero coefficient.
* Engine work can use the original [native/0](native/0) or the optional [native/14](native/14) and [native/71](native/71). These read the same stable object, with no return requirement.
* The joint minimax question for the original menu is closed. A further unresolved objective is the smallest **mean** expenditure subject to the improved 24-operation maximum on an enlarged menu, including the price of programming it. The minimum-use theorem alone does not solve that problem. Mandatory return or moving the hidden object would also change the state being optimized.

The isolated branch research/force-discovery-d92abba records 26c30f91 for the common-path proof, c7ba5163 for the geometric and signed checks, 25c8bbb6 for the actor classification, 254ed311 for the exact deployment tradeoff, cdcc8ff7 for Lean and compiled clocks, and 9912b187 for native lower certificates and replay. The final checkpoint adds the verified accounting and visualization.

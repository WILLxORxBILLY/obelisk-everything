# Acquisition, memory and discovery

[Ledger](ledger) · [Computed totals](bill.json) · [Job wrapper](../discovery-free/charge.py) · [Benchmark](test.cpp) · [Timing observations](timing.log)

## Distinct objectives

Against the optimal cold rectangle with a fresh chart every time, worst provisioning falls from 19Nr + 6Nt to 19Nr + (5N + 1)t for nonnegative read and turn prices r,t. This is an exact improvement of (N − 1)t. It charges the turns required to stay inside the closed family. A mandatory final physical reset would add a new constraint.

Under independent uniform inputs, [mean.py](mean.py) counts each signed-support branch of the compiled policy and checks against the expanded transition graph. All rows assigned to one template give the same probabilities of arriving at each successor template. Every leaf corresponds to 16 signed states, so divide the row by 270. The warm matrix has a strictly positive third power. Solving its stationary equations in rationals gives [the exact mean](evidence/mean.json). It is **11.5 reads plus 4.79968213 turns**, including 0.35152360 turns after the fourth hit. The 15 warm templates may have different costs conditional on entry. Uniform minimality is established for reads alone. The earlier [mean-optimal one-object controller](../discovery-expend/README.md) uses only 398/135 turns with a fresh reader frame. A free fresh frame is a strong resource in that comparison.

## Dispatch cost

The packed image uses 682,288 bytes versus 11,528,840 bytes in the expanded table, a 16.90-fold reduction. The persistent instrument state takes 12 bytes in the tested ABI. Code, transient registers, loader pointers and device are additional. The 414,720-byte decoder is included. It returns the original integer ID, saving a separate downstream lookup.

The measured CPU was an AMD EPYC 9V45 on a shared Linux host with GCC optimization and assertions enabled. A simulation creates independent response tapes for the same 200,000 pseudo-random objects per policy. The timers exclude tape preparation, physical I/O and simulator motion. Twelve paired runs alternate order. Repeated cold use of this same image with free reader reset took **33.96 ns** median per object. Warm stream dispatch took **43.27 ns**. Ranges were 31.91–36.37 and 39.61–48.46 ns. Medians of aggregate runs are neither worst-case latencies nor evidence of hardware speedup.

As a planning calculation, if h bounds incremental control time per object and C is one-time setup and discovery time, recovering C through saved worst-case actuator budget needs N(t − h) > C + t. No gain is guaranteed by that inequality when h ≥ t. For scale only, substitute the measured median gap 9.31 ns, a hypothetical 1 µs turn and all 123.21 pre-replay job seconds. This yields roughly 124.4 million objects. The median gap is not a proven bound on h. The earlier work, optional builds, verification replays and integration would raise C if charged. Actual expected savings require the physical device times and policies' input-dependent costs.

## Work receipts

The six jobs for source replay, bank, input, census, perpetual elimination and compact policy synthesis took 42.249 summed seconds. Elimination alone including compilation took 28.508 seconds. Other measured tasks include all menu trials, the full alternative, signed expansion, packing, exact means, physical replay, native derivation, Lean, presentation tests and rendering. The 24 pre-replay receipts total 123.209 job seconds and 123.094 CPU seconds with maximum child RSS of 516,752 KiB. This includes an omitted argument in the first menu replay and three failed Lean iterations fixing tactics and induction variable binding. The final axiom log is clean of sorryAx.

Reported wall figures add individual elapsed job times including concurrent jobs. Peak is the largest child maximum RSS, without adding simultaneous processes. Receipts exclude model inference, earlier research, inspection and exploratory shell commands outside the wrapper, writing, Git/network and publication. The prepared historical engine was reused. Its [previous cold build](../discovery-cost/cold.json) separately cost 250.509 seconds. These are measured charges within the stated boundary, not a full energy or end-to-end accounting.

Two clean detached GitHub replays took [98.957 seconds](ledger/remote.json) at [44b572a7](https://github.com/WILLxORxBILLY/obelisk-everything/tree/44b572a7a24e82a3c4ccb3b2ee3ecc80398256ee/new/discovery-internal) and [103.970 seconds](ledger/remote2.json) at [c7a0ac38](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c7a0ac3899816d674cb2f6407d31b7f00a311ad0/new/discovery-internal). The latter includes the anonymous reconstruction and exact stationary mean. Total recorded jobs including both replays took 326.136 summed seconds. Final packaging adds documentation, the latter receipt, updated accounting and hashes.

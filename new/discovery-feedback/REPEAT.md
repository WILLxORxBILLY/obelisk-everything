# Costs, scope and handoff

[Ledger](ledger) · [Summary](bill.json) · [Aggregation](bill.py) · [Timing wrapper](../discovery-free/charge.py) · [CPU samples](evidence/samples.csv)

## What discovery cost

On a prepared Linux host, the following measurements include process startup and compilation where applicable. Peak is the maximum child RSS in KiB reported by the resource wrapper, not aggregate concurrent use. Job seconds sum wall durations. The 11-job pipeline is a subset of the first 17 receipts.

| Work | Job seconds | CPU seconds | Peak KiB |
|---|---:|---:|---:|
| Historical port replay | 6.337 | 6.335 | 484,840 |
| Bank reconstruction | 0.137 | 0.136 | 20,824 |
| First joint tree including bank audit and lower bound | 0.210 | 0.209 | 17,808 |
| Independent signed lower bound | 0.299 | 0.298 | 25,344 |
| Compiled mean solver including generation and build | 35.888 | 35.822 | 411,456 |
| Original Core and Rust controller synthesis | 3.435 | 3.413 | 119,472 |
| Signed execution, native controls and neighbor audit | 2.105 | 2.103 | 68,600 |
| Adverse subset extraction and Lean | 21.822 | 21.737 | 285,828 |
| Packing, exhaustive path checks and benchmark | 2.139 | 2.136 | 216,444 |
| **Successful pipeline with both additional policy replays** | **73.126** | **72.939** | **484,840** |
| **All initial jobs including failed optimizer, exploration and plot** | **113.390** | **113.491** | **2,654,132** |
| Separate remote replay | 72.371 | 72.282 | 484,908 |
| **All 18 receipts** | **185.761** | **185.773** | **2,654,132** |

The Python mean search ran for 37.279 seconds under a 2,700,000 KiB virtual-memory limit and failed during recursive caching. The result uses the separately rebuilt C++ search. Exploratory jobs include the all-miss attempt, subset extraction and two feasibility probes. One preliminary tree run lost its timing record when a logging pipe closed early. Its repeat succeeded. Unmetered costs include that invocation, shell inspections, authoring, inference, installation, transfer, publication and prior research. Reusing the original native engines also excludes their [historical cold build](../discovery-cost/cold.json) of 250.509 seconds. No energy or end-to-end laboratory measurement is available.

The [remote receipt](ledger/remote.json) covers the clean detached GitHub checkout of [afd801c0](https://github.com/WILLxORxBILLY/obelisk-everything/tree/afd801c01236368033dbabe4799ae874e4121263/new/discovery-feedback), the 123-file manifest and the complete verification script with prepared engines. The final packaging adds this receipt, updated totals, documentation and the independently replayable plot.

## Online comparison

[Benchmark source](bench.cpp) on AMD EPYC 9V45, GCC 14.2, -O3 -march=native. Use a preloaded 4,320 by 256 byte table of signed grades, with addresses and polarity specialized offline for both programs. The compact adaptive representation occupies 2,118 bytes versus 100 for the fixed sequence. Execution follows branches or iterates the fixed commands, reading the designated bytes and accumulating a base-three transcript starting at 1. Both programs produce 4,320 unique codes. An unsigned 64-bit accumulator is sufficient since twice 3^38 is less than 2^64. No simulated physical latency, real actuation, noisy readout or final conversion from transcript to historical index is timed. The C++ benchmark targets the specialized program, not the Boolean interpreter.

Shuffle the bank before each pair, alternate the order, repeat the same shuffle 40 times per sample. Discard two warm-up pairs and retain all 21 measured pairs including the outlier. The median time per object is 30.802 ns for feedback (quartiles 29.029 and 31.247), 29.531 ns fixed (29.087 and 30.154). The median **paired** difference is +0.583 ns (−0.004 to +1.349). These samples do not establish a CPU speedup. Hardware, branch prediction, cache locality and execution order matter.

Let r and t be additional times per physical reading and frame turn. Let h include all other incremental online costs of feedback, including decision latency, decoding, preparation and any required reset difference. Against the 38/12 baseline, mean savings per uniformly drawn object are 26.5r + (12 − 398/135)t − h. For worst-case budgeting use 19r + 6t minus the worst extra overhead. Positive savings S repay additional one-time discovery cost C after floor(C/S)+1 uses in common units. Otherwise no amortization follows. Different prior weights or movement prices may change the chosen policy. A blind comparison with the 9-turn fixed schedule must also account for its 40 readings.

## Scope and routing

The [original sources](../discovery-uniform/sources/Register.md) and historical case witness supply semantics. The observable, identity demand, uniform weights for means, fixed hidden object, free endpoint, prices, search order, Bellman solver, representation and capacity of the native adapter are supplied. The algorithm checks force on surviving distinctions. It does not select this application or units from the foundations alone. Decision trees, hitting set, finite dynamic programming and circuit sharing are standard. [Earlier geometry and prior art](../discovery-recursion/STATE.md) cover the underlying signed bank and separate-start bound. The new claims concern this exact feedback acquisition problem. No claim of general complexity separation, literature priority, cryptographic application or physical advantage is made.

* For the proof team, the reusable step is the equality test of [MEAN.md](MEAN.md). The minimum-turn obstruction is independently checked by [Game.lean](evidence/Game.lean).
* For the engine team, [Tick12](native/Tick12.obl) and [Last](native/Last.obl) exhibit native action synthesis and a concrete failed history. [controller.py](controller.py) interprets the resulting network. [feedback.bin](evidence/feedback.bin) is the small operational form.
* For acquisition research, the open cost question is whether extra readings reduce mean movement below 398/135 and by how much. The chargeability filter is exact at minimum mean readings. It cannot be assumed at other prices. A separate challenge is full signed restoration after each feedback path. Terminal frame signs and order would then enter the recurrence. The present results never assume a free physical reset.

Published sequentially on research/force-discovery-d92abba at db8d4663 (first joint witness), cb3cb91f (ternary lower check), 78218f42 (mean optimum), 8d7cacaf (native feedback), a252da85 (Lean obstruction) and afd801c0 (packed program and replay). The final documentation checkpoint follows them.

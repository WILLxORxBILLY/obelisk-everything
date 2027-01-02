# Cost of discovering and running the trade

[Individual charges](ledger) · [Totals](bill.json) · [Aggregator](bill.py) · [Paired samples](compare.log)

## Computation and storage

On Linux x86-64, AMD EPYC 9V45, GCC 14 with -O3 -march=native, Python 3.12, Lean 4.15.0 and the prepared historical engines, the primary route through source replay, corrected screen, feasibility, synthesis, full audit and deployment used 179.006 summed job seconds and 178.787 CPU seconds. Its largest child RSS was 2,671,888 KiB. Recorded pre-replay work includes the following jobs.

| Stage | Job seconds |
|---|---:|
| Source reconstruction, comparison and old fixed point | 36.310 |
| Initial rejected exclusion | 5.117 |
| Corrected exclusion | 9.804 |
| Feasibility including five, six and seven | 10.605 |
| Main synthesis, 30,351,994 residual states and 7,780,514 shared expressions | 75.973 |
| Premature audit before policy output closed | 1.145 |
| Complete signed replay and balance audit | 17.683 |
| Compiler, physical replay and paired study | 28.632 |
| Universal lower comparison, 32,579,927 states and 18,438,816 expressions | 110.114 |
| Fixed-handoff control | 29.825 |
| Lean | 6.656 |

[All 18 pre-replay jobs](bill.json), including native experiments, exact stationary calculations, controls and plotting, took 334.983 summed elapsed seconds and 334.692 CPU seconds with 5,249,180 KiB maximum child RSS. C++ build time is included. Jobs overlapped. Peak is the largest individual reported child RSS, without adding simultaneous processes. The invalid exclusion omitted unrequested visible grades. The failed audit read 3,497 of 3,529 rows before the file was complete. The credited audit ran after process exit. The replay script sequences these operations.

The earlier [cold engine build](../discovery-cost/cold.json) separately took 250.509 seconds. Model inference, prior research, writing, unmetered shell inspection, transfer and publication are outside these job receipts. These timings do not measure energy or physical device latency.

## Expenditure in operation

The new controller image costs 639,328 extra bytes. Persistent mutable state is still 12 bytes. Code, program loader, transient memory and the physical instrument are additional. Against the old optimum with a separate five-turn cap, the new steady-state mean saves 0.130980333251 turns per object. Expected reads remain 11.5. The total mean is 14.402100955049 at equal prices, a 0.9013% reduction. Worst-case operation count stays 24 for a warm trial and 25 for the initial trial.

The [paired benchmark](../discovery-average/compare.cpp) uses identical pseudo-random IDs for both policies. Each stream starts once. On 500,000 objects it measures 1,516,038 versus 1,452,062 turns and 5,750,375 versus 5,752,163 readings. Thus 63,976 turns and 62,188 total operations were saved on this sample. Theoretical values are from rational certificates. A specific sample can have different reading counts.

Two warmup pairs precede twenty timed pairs in alternating order. Timed runs use prerecorded answers and include full ID decoding. The two medians were 46.74 ns and 49.99 ns. The median paired increase was **6.9121 ns**. Only two of twenty pairs favored the new dispatcher. Subtracting separate medians answers a different statistic. The benchmark excludes the simulated acquisition itself. The result is a physical-operation reduction with increased control work on this host.

## Amortization

Let t be seconds per physical turn and h the incremental control and integration overhead per trial. The limiting saving is S = 0.130980333251t − h, assuming equal per-read time. With the observed paired median for h, a turn would need to cost more than about 52.8 ns for S to be positive. For one-time cost C, C/S estimates the trials to amortize when S is positive, ignoring bounded cold effects. For a hypothetical 1 µs turn and that median overhead, recovering the 179.006-second primary route takes approximately 1.44 billion objects. Charging the full pre-replay 334.983 seconds takes approximately 2.70 billion. Replay, toolchain and integration charges increase the numerator. These examples are conditional estimates.

## Remote verification

The [main replay](ledger/remote.json) at [f6bf6636](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f6bf66363945ca58d49d3e10d1bc5a55e352e897/new/discovery-budget) took 167.496 elapsed seconds with overlapping jobs. The [old-exit control replay](ledger/remote_control.json) at [524ba01d](https://github.com/WILLxORxBILLY/obelisk-everything/tree/524ba01d4bcaa1490f1d82c3977d52cefc7d0ccc/new/discovery-budget) took 29.717 seconds. Its intermediate commit included the control receipt with an out-of-date aggregate. The final ledger includes that receipt, both remote jobs and presentation work. All 20 receipts total 532.195 summed elapsed seconds and 642.479 CPU seconds. Packaging and final manifest comparisons are unmetered.

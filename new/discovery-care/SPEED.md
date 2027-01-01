# Single-request execution after the exact guard test

[Standalone EarlyMask C header](speed/early_new.h) · [Tail header](speed/late_new.h) · [All samples](speed/results.json) · [Driver](compare.py) · [Source net](finals/ext3/net.json) · [Proof](REPAIR.md)

EarlyMask on the 185 / 998 circuit takes **24.727 ns on returns and 24.487 ns on mixed**. The same optimization on the 238 / 877 circuit takes 25.464 and 25.434 ns. The difference between these medians is 2.9% and 3.7% of the comparator. The 185 version wins 37/40 and 35/40 within-cell comparisons. Against the earlier 185 implementation it wins 40/40 on both. This comparison includes all eight routines in the same binaries. These are single-request dependent calls with all 64 bits checked, without any queued input. No claims about other machines or workloads.

| Program | Returns ns | Mixed ns | Paired saving by 185 EarlyMask, ns | Wins by 185 EarlyMask |
|---|---:|---:|---:|---:|
| 238 / 1060 direct | 29.072 | 29.087 | 4.227 / 4.373 | 40 / 40 |
| 185 / 1194 slim | 27.554 | 27.586 | 2.933 / 3.057 | 40 / 40 |
| 238 / 877 Split | 27.275 | 27.391 | 2.834 / 2.763 | 40 / 40 |
| 185 / 998 Split | 27.005 | 26.855 | 2.342 / 2.413 | 40 / 40 |
| 238 / 877 Tail | 25.530 | 25.395 | 0.918 / 1.037 | 36 / 36 |
| 185 / 998 Tail | 24.904 | 24.877 | 0.375 / 0.264 | 29 / 26 |
| 238 / 877 EarlyMask | 25.464 | 25.434 | 0.740 / 1.084 | 37 / 35 |
| 185 / 998 EarlyMask | 24.727 | 24.487 | — | — |

Last two columns give returns then mixed. The paired median subtracts within a build and CPU before taking the median. Eight cyclic source orderings × five pinned CPUs × 16 interleaved rounds × 15,840 dependent requests per stream per program. Repeated observations on one host are correlated. Each process checks every program on every key and request before timing. Both standalone headers were compiled and exercised through their exported ABI against all 8192 rows. Timings measure the same function bodies in the [benchmark](../discovery-compact/measure.c). The two headers define the same symbol, so choose one per program.

The [guard law](RELEASE.md) removes a late dependency across nonlinear operations. In the run above even Tail alone beats Tail at 238 in 35 and 31 cells. EarlyMask spends an extra two vector constants to select the guard in parallel. Both apply one final vector mask. The binary product count is for the original Boolean circuit. In particular [the full scalar bypass with fixed intermediate wires](REPAIR.md) would cost **191** products even with free XORs. The fast header uses vector operations and fixed coefficient storage.

## Price at deployment

The [selected pipeline](ledger/bill.json) took 194.775 s. Add 2.817 s for the discovery and repair sweep, 1.850 s for [the six-way pilot](release/cpu.json) and 10.311 s for this eight-way run including emission, verification and timing. This gives **209.753 s** for the named runs combined. It charges the comparator, earlier timing experiments included in the pipeline, and history calculations to the new implementation. It omits the historical costs [listed separately](README.md#paying-for-discovery), the separate width scan, exploratory permutation trials, Lean Guard checking, rendering, distribution and fresh repeats. It is an explicit selection of measured runs, without a full historical bill. The 10.311 s includes 1.877 s through the standalone tests.

| Existing deployment | Bill divided by measured paired savings, billions of requests on returns / mixed |
|---|---:|
| 238 direct | 49.6 / 48.0 |
| Previous 185 slim | 71.5 / 68.6 |
| 185 Split | 89.5 / 86.9 |
| 238 Tail | 228.4 / 202.2 |
| 238 EarlyMask | 283.5 / 193.5 |

Savings can drift. The 238 Tail median on mixed is slightly faster than the 238 EarlyMask median. The optimized comparator matters. For an existing Split source program charging just the 14.978 seconds of additional sweep, pilot and eight-way comparison would give about 6.4 / 6.2 billion requests against 185 Split.

## Repeat

Use the [replay environment](README.md#replay). GCC 14.2.0 -O3 -march=native -falign-functions=64 -std=gnu11 on AMD EPYC 9V45, CPython 3.12.14. Exit 0.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-speed:../discovery-compact OUT="$tmp" python3 -B compare.py finals
for h in early_new late_new logic; do cmp "speed/$h.h" "$tmp/$h.h"; done
```

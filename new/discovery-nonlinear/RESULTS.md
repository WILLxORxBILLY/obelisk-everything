# The eight-way comparison

[Tree header](final/tree.h) • [All samples](final/results.json) • [Assembly](final/assembly.txt) • [Driver](race.py) • [SVG](pairs.svg)

![Paired timings](pairs.png)

Medians of 40 cell medians per workload, nanoseconds per dependent step.

| Fixed-address source | Returns | Mixed |
|---|---:|---:|
| Direct47 | 15.435 | 15.450 |
| Direct53 | 15.674 | 15.638 |
| Merge, duplicate live label | 14.256 | 14.278 |
| Early zero label | 15.537 | 15.527 |
| **Tree, deferred validity** | **14.108** | **14.102** |

Tree wins 40/40 and 40/40 against the recompiled Direct47, saving median paired 1.324 and 1.329 ns. It wins 40/40 and 39/40 against Direct53. The old baseline itself now beats the historical 16 ns mark. Tree clears 16 in 40/40 and 38/40 cells, worst cell 19.134 ns. The smaller interface alone does not explain speed. Eager validity and sequential dispatch changed the measured result.

| Indexed memory allowed | Payload bytes | Returns | Mixed |
|---|---:|---:|---:|
| Symbol dictionary | 6424 | 4.024 | 4.023 |
| Dense quotient | 15808 | 2.934 | 2.920 |
| Raw table | 65536 | 1.986 | 1.815 |

These implementations can address memory using inputs. With that permission the simplest table wins here. No claim of universal CPU leadership, gate minimization, or a new lower bound on time.

## Protocol

Use the [unchanged harness](../discovery-compact/measure.c) and machine files. GCC 14.2.0 -O3 -march=native -falign-functions=64 -std=gnu11, Linux EPYC 9V45 virtual host. Eight cyclic code layouts, seeded timing order and CPU order on five pinned CPUs. Each cell contains 16 interleaved trials per function per workload with 15840 calls each. All 64 returned bits feed a checksum and the next state is extracted after every step. All 8192 inputs checked for each function before timing. Four standalone ABIs also checked exhaustively. Cells share hardware, samples and code so they are not independent replications. Layout order cannot establish a universal ranking. The [driver charge](ledger/final.json) includes all timing work.

In Tree, 26 two-source byte permutations read thirteen padded columns, seven GFNI instructions copy equal bits, six masked muxes route the request and a final mask suppresses invalid residuals. There are 61 distinct vector literals, equivalent to 3904 bytes before compiler layout. The standalone GCC assembly has RIP-relative explicit loads only and no conditional jumps. Register permutations depend on inputs. This observation concerns this build and does not certify side-channel security.

Replay under [pilot environment](PILOT.md) with race.py in a fresh OUT directory. Compare final/logic.h and final/tree.h against the new files. Regenerate the plot from stored timing data with python3 -B plot.py. All three exit 0.

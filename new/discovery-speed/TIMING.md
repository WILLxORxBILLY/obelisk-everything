# Dependent execution on the same CPU

[Measurements](benchmark/results.json) · [First translation unit](benchmark/logic.h) · [Driver](benchmark.py) · [C verifier and timing loop](../discovery-compact/measure.c)

The timing comparison fixes the [185 / 1194 source](audit/net.json) and the [238 / 1060 source](../discovery-compact/shared/net.json). Take the fastest development strategy for each, also report 238 with the same lowering as 185, and include both scalar versions. GCC 14.2.0 -O3 -march=native -falign-functions=64 -std=gnu11, AMD EPYC 9V45. Five cyclic source orders, seeded permutations of timing and CPU order, five pinned CPUs per build. Each program is checked on all 8192 keys per invocation. Every timed round uses 15840 dependent requests. Each response contributes to the checksum and the ten output state bits feed the next request. No batching across requests.

| Program | Returns and pops ns | Mixed ns |
|---|---:|---:|
| 238 scalar | 236.84 | 235.90 |
| 185 scalar | 246.03 | 244.16 |
| 238 direct | **28.09** | **28.01** |
| 238 slim | 29.55 | 29.62 |
| 185 slim | **26.86** | **26.93** |

Entries are medians over 25 build-CPU cells, each cell a median of ten rounds. The median within-cell savings versus 238 direct were 1.304 and 1.170 ns. 185 slim was faster in 24/25 cells on each stream. Against 238 slim the corresponding counts are 24 and 25. The cells reuse one host and CPU cores. They are not independent samples of machines. Tiny differences can reverse across builds. The scalar baseline in this binary is much slower than its historical 122 ns and the scalar new net is slower still. This is why the main comparison uses the fastest packed baseline. The earlier memory-lookup approach is outside this table-free comparison.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -B benchmark.py audit
cmp "$tmp/logic.h" benchmark/logic.h
```

Linux x86-64, CPython 3.12.14, same [instruction requirements](PACKED.md). Exit 0.

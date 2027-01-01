# A matched timing test on the full controller

[181 / 989 C header](match/cut181.h) · [180 / 1042](match/cut180.h) · [179 / 1101](match/cut179.h) · [Every sample](match/results.json) · [Driver](match.py)

The 181 / 989 program with the [58-bit cut](CUT.md) beats the earlier 185 EarlyMask in all **80 paired cells**. The critical control is to recompile the older 185 and 238 with the same method. Both then run near 18 ns. The evidence supports a speedup from changing the implementation across programs. It does not support attributing the speedup to reducing the gate count.

| Program | Returns ns | Mixed ns | Paired advantage of 181, ns | Wins for 181 |
|---|---:|---:|---|---|
| Previous 185 EarlyMask | 24.645 | 24.562 | 6.364 / 6.305 | 40 / 40 |
| Previous 238 EarlyMask | 25.785 | 25.540 | 7.390 / 7.398 | 40 / 40 |
| 179 / 1101 Cut | 17.877 | 17.812 | −0.282 / −0.257 | 11 / 11 |
| 180 / 1042 Cut | 18.098 | 18.082 | −0.029 / −0.011 | 17 / 20 |
| **181 / 989 Cut** | **18.199** | **18.081** | — | — |
| 181 / 997 original guard Cut | 18.158 | 18.105 | −0.025 / −0.018 | 19 / 17 |
| 185 / 998 Cut | 18.120 | 18.101 | −0.018 / 0.004 | 19 / 20 |
| 238 / 877 Cut | 18.065 | 18.128 | −0.103 / 0.032 | 11 / 25 |

The 179-product point spends 112 more XORs than 181. Its 62 coordinates also fit eight byte columns. The 181 point saves four products and nine XORs over the previous 185. Its median times improve by 26.2% and 26.4% respectively compared with the earlier lowering on this run. The two last fields report returns then mixed, with subtraction done inside each pair.

The [unchanged timing harness](../discovery-compact/measure.c) checks all response bits on all 8192 input rows for every variant before each timing process. Each call consumes the preceding state and contributes the entire reply to the checksum. There is no batching or lookahead. Three standalone functions were also checked through their actual ABI. Only use one header in a translation unit. No persistent state besides the ten pins is required. Use of state-indexed register tables is an explicit compiler choice. This test does not establish a sub-24.5 ns result in a model banning all such tables.

Eight cyclic source orders and seeded timing order permutations on five pinned CPUs, 16 interleaved rounds of 15840 requests per program per cell. Each entry is the median of cell medians. These are correlated measurements on one AMD EPYC 9V45 host. CPython 3.12.14, GCC 14.2 -O3 -march=native -falign-functions=64 -std=gnu11. The [run](match.json) took 9.448 s from stored sources, including emission and validation. Exit 0.

```bash
d=$(mktemp -d)
PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact OUT="$d" python3 -B match.py
for h in match/*.h; do cmp "$h" "$d/${h##*/}"; done
```

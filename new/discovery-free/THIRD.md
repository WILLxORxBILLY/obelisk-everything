# 181 products with 997 XORs

[Gate program](third/g1/net.json) · [Trajectory](third/g1/trace.json) · [First timing experiment](pilot/cpu.json)

After replacing the 18-product sparse decoder by the [optimal 15](MINIMUM.md), run three 48000-round transposed edits on all the linear wires. The best result has **four fewer products and one fewer XOR** than 185 / 998. The symbolic check compares all operands with the rewritten 181 program, and each program agrees with the original raw data on all 524288 bits. The separate checker took 0.415 seconds. Three concurrent runs.

| Seed | XORs | Wall s | CPU s |
|---|---:|---:|---:|
| 1 | 997 | 49.156 | 49.145 |
| 3 | 1001 | 50.101 | 50.048 |
| 7 | 998 | 50.463 | 50.441 |

[First pilot](fast.py) tries EarlyMask and register permutations on the low, high or both input groups. It checks every routine with the [same harness](../discovery-compact/measure.c). The fastest medians were 24.80 / 26.06 ns per dependent request for Low, versus 25.82 / 26.25 for the original 185 EarlyMask. The 24.5 target remains open in this pilot. Host AMD EPYC 9V45, GCC 14.2 -O3 -march=native -std=gnu11, ten rounds per cell, five pinned CPUs. An earlier exploratory multiple inheritance test picked the older Pull lowering by method resolution and was discarded.

Use the environment and compiled editor in [FIRST](FIRST.md). CPython 3.12.14, exit 0.

```bash
for i in 1 3 7; do
  OUT="$d/g$i" python3 -B ../discovery-care/edit.py minimum/net.json "$F" "$d/dual" "$i" 48000
  diff -qr third/g$i "$d/g$i"
done
OUT="$d" python3 -B ../discovery-care/certify.py minimum/net.json "$F" "$d"/g{1,3,7}
OUT="$d/pilot" python3 -B fast.py
cmp pilot/logic.h "$d/pilot/logic.h"
```

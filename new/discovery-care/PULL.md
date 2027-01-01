# Anticipate the live-dependent part

[Compiler](parallel.py) · [Generated programs](parallel/logic.h) · [Development measurements](parallel/cpu.json)

The middle layer contains six products of the form w xᵢ where w is a common bit and xᵢ are input pins. For every linear response map A, the pointwise identity A(w x) = w A(x) holds because w distributes across XOR. Thus compute A(x) while the state mixture is still running. The same principle applies to the linear inputs of the last product layer. When w is ready, broadcast it once and apply an AND followed by XOR in one ternary instruction per group. The Split variant also reduces the earlier and later parts of a large final parity tree separately. These instructions are charged in the plans.

Both optimized source nets run on the identical [full-cube and dependent-stream harness](../discovery-compact/measure.c). AMD EPYC 9V45, GCC 14.2.0 -O3 -march=native -std=gnu11, 12 rounds per stream on each of five pinned CPUs. Median of five medians, ns per request.

| Method | 238 returns | 185 returns | 238 mixed | 185 mixed |
|---|---:|---:|---:|---:|
| Previous slim schedule | 30.39 | 27.48 | 30.52 | 27.40 |
| Pull | 30.28 | 26.29 | 29.25 | 27.29 |
| Split | 27.50 | 26.36 | 27.67 | 26.94 |

These are development measurements on one host. Individual CPU results overlap. The 998-XOR program has the same product signatures as the earlier 1194-XOR program. Affine lowering erases much of the difference. The hardware result cannot be attributed to deleting XOR gates alone.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-speed:../discovery-compact OUT="$tmp" python3 -B parallel.py
cmp parallel/logic.h "$tmp/logic.h"
```

CPython 3.12.14, exit 0. Requires BMI2, AVX-512 BW, VBMI, GFNI, taskset.

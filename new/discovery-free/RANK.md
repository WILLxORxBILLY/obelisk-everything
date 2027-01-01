# Use the shape of the active domain for one-request execution

[Compiler](rank.py) · [Pilot C](rank/logic.h) · [Samples and prices](rank/cpu.json)

The recovered guard has a special property. For each setting of the sparse five pins y, the other five pins x are live exactly on an initial interval. The 32 lengths always sum to 231 in this instance. The compiler checks each row as a binary mask v with v AND (v+1) = 0. Exclusive prefix sums give disjoint intervals. Thus x + offset[y] is a bijection from the live domain to 0 through 230. Inactive calls may produce arbitrary speculative indices, since the final delta is masked to zero. The unchanged state is restored afterwards.

Cut the [181 / 997 program](THIRD.md) immediately before the remaining 28 command-sensitive products. On each active state, evaluate the upstream products, including the six raw pin restorations. Compile the state part of each late operand and each direct output parity into two 64-bit words. Command contributions are separate affine maps of the one-hot command. Combine each late pair with AND and apply the final affine map. The state cut uses **4096 bytes** of coefficient tables, 16 columns padded to 256. All 16 are selected with register shuffles over fixed constants. This is partial evaluation with state-indexed intermediate tables. Some coefficients include static answer bits. No 8192-row response table, command batching, extra persistent state, or data-dependent memory address in the generated expressions. Machine instructions have a different cost than binary gates.

First pilot, medians across five pinned CPUs of six interleaved rounds per variant. All routines checked on 8192 inputs with the [same verifier](../discovery-compact/measure.c), then 15840 dependent calls per round. ns/request.

| Implementation | Returns | Mixed |
|---|---:|---:|
| 185 / 998 EarlyMask | 25.00 | 25.23 |
| 181 / 997 EarlyMask | 25.96 | 24.94 |
| 181 / 997 Rank | **18.54** | **19.04** |

One host, AMD EPYC 9V45. GCC 14.2 -O3 -march=native -std=gnu11, CPython 3.12.14. Driver elapsed 1.185 s starting with stored sources. This compiler can be applied to other programs. The timing comparison isolates the schedule change, without attributing it to four fewer products.

```bash
d=$(mktemp -d)
PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact OUT="$d" python3 -B rank.py
cmp rank/logic.h "$d/logic.h"
```

Exit 0.

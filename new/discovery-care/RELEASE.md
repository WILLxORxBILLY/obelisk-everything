# Delay the active test to the end

[Compiler](late.py) · [First C comparison](release/logic.h) · [First timing samples](release/cpu.json)

The same bit w occurs in six middle products with raw inputs. For each program, recover the repeated factor and the identity shift s. Define D(x,a) = reply(x,a) XOR (x << s). Check w = [D ≠ 0] against all 8192 source evaluations and check the projection to x is exact. There are 231 active and 793 inactive states. This certificate is stronger than the implication the optimization needs.

Write D = G(u, w p), where u collects all other inputs to the downstream subcircuit, p is a vector of raw pins and w p multiplies each of them by the bit w. **D = w G(u,p)**. On the w=1 slice the two evaluations agree term by term. On the w=0 slice the left side is zero by certificate and the right side by construction. This holds for arbitrary nonlinear G. Simply deleting the six gates without masking is unsafe. The first full response is recovered by XOR with x << s. Induction then preserves every later response.

The [previous Pull](PULL.md) moved linear contributions before w but waited for w before the next products. Now the full downstream calculation runs speculatively on raw pins. Tail retains w in the packed computation, broadcasts it and finishes with (base XOR restore) AND w in a single ternary instruction. EarlyMask separately derives a 32-byte index map padded to 64 and a 16×32-bit bank of activity bits. It selects a constant row in a vector register and uses an independent bit test for the final mask. This alternative pays for an extra classifier. Neither version reads answers from a data-dependent address. The packed gate cost differs from the 185 / 998 Boolean source.

First dependent timings in ns/request, median of five pinned CPU medians, 12 rounds per stream. The full relation was checked for all six routines. AMD EPYC 9V45, GCC 14.2, -O3 -march=native -std=gnu11, CPython 3.12.14.

| Implementation | Returns | Mixed |
|---|---:|---:|
| 238 Split | 26.13 | 27.43 |
| 185 Split | 26.02 | 26.98 |
| 238 Tail | 25.25 | 25.46 |
| 185 Tail | 24.69 | 24.60 |
| 238 EarlyMask | 24.87 | 25.50 |
| 185 EarlyMask | 24.50 | 24.35 |

The main gain is shared by both product counts. A separate exploratory test replacing the input matrices with byte permutations gave mixed results and was not used here.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-speed:../discovery-compact OUT="$tmp" python3 -B late.py
cmp "$tmp/logic.h" release/logic.h
```

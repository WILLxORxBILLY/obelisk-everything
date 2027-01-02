# Price the decoder before claiming a win

[First trial](pilot1/cpu.json) and [emitted source](pilot1/logic.h) for [lower.py](lower.py). Full two-stream [harness](../discovery-compact/measure.c), 8192 exact comparisons per entry per process and 14 rotations on five pinned CPUs in one layout. GCC 14.2.0 -O3 -march=native -std=gnu11 on EPYC 9V45. Indicative medians of per-CPU medians, ns per dependent step.

| Implementation | Indexed payload bytes | Returns | Mixed |
|---|---:|---:|---:|
| Direct47 | 0 | 16.16 | 15.60 |
| Direct53 | 0 | 16.36 | 15.87 |
| Register symbol | 0 | 18.22 | 18.36 |
| Memory symbol | 6424 | 4.13 | 4.08 |
| Split | 10264 | 3.22 | 3.17 |
| Dense quotient | 15808 | 3.00 | 2.95 |
| Raw responses | 65536 | 2.03 | 1.84 |

The memory symbol program uses the minimum eight-bit residual class, a base word per class, a byte per class and request, and a dictionary of 213 motion words. Split replaces symbol plus dictionary with shifted 32-bit corrections. Dense uses full residuals. Indexed memory is a different regime and raw is fastest here. Zero indexed bytes still entails loads of fixed vector constants. The first register candidate uses an eight-bit prefix index (one duplicate live class), six base columns, six symbol columns and three correction columns. Its serial dictionary lookup loses.

Run from here with an empty OUT directory. [Paid trial](ledger/pilot1.json) includes emission, compilation, testing and timing. The earlier failed assertion due to unfilled lanes is [charged separately](ledger/padding-error.json). CPython 3.12.14, exit 0 on corrected trial.

```bash
export PYTHONPATH=.:../discovery-free:../discovery-care:../discovery-speed:../discovery-compact:../discovery-marker:../force-discovery:../discovery-self
export F=../discovery-marker/machine/raw.bin OUT=$(mktemp -d)
python3 -B pilot.py
cmp pilot1/logic.h "$OUT/logic.h"
```

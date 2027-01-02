# Remove the second dependent lookup

For each request, group the 64 bits of its correction (XOR with the repeated reply slice) by **equality over states**. Delete the always-zero group. A group requires one representative when the only allowed fanout operation is copying one source bit to each position. Distinct nonzero columns cannot share such a source, so this is sharp for that local operation. [The compiler](lower.py) finds 7, 7, 7, 7, 6, 16, 0, 0. These require only seven byte columns after separate packing. Six more store the base. The price is more constant data than Direct47. This is not a 47-to-13 bit comparison.

Each active state chooses its byte within each column by the eight-bit prefix index of [the first experiment](PILOT.md). The lookup from index to outputs is nonlinear. Each GFNI matrix here merely copies bits, with at most one source per destination in that group. Select the requested correction by mask, XOR the base, gate inactive cases and restore the state. Copy-fanout, ordering, grouping into bytes, prefix addressing and instructions are supplied implementation choices.

[Single-layout pilot](pilot2/cpu.json) • [Emitted code](pilot2/logic.h) • [Driver](second.py) • [Cost](ledger/pilot2.json)

| ns per step | Returns | Mixed |
|---|---:|---:|
| Direct47 | 15.68 | 15.49 |
| Direct53 | 15.83 | 15.64 |
| Two lookups | 17.71 | 17.80 |
| Literal masked XOR | 14.99 | 15.02 |
| Sequential mask merge | **14.37** | **14.34** |
| Aligned bit positions | 15.23 | 15.24 |

All five pinned CPUs, twelve samples each, all 8192 replies before timing. Replay as in [pilot one](PILOT.md) substituting second.py and pilot2. Same flags and environment, exit 0. This is exploratory evidence, including a baseline already below 16 on this run.

# Detached GitHub replay

Fetched [a036c2bb](https://github.com/WILLxORxBILLY/obelisk-everything/commit/a036c2bb38c6cfe3be07fbd37dabff814eb2c0ad) from the isolated branch into a separate sparse Git checkout with the prior dependencies. Compared FETCH_HEAD to the publishing checkout, checked out the exact commit detached, verified all 74 hashes, ran bash verify.sh against the pinned build and checked for a clean checkout. All succeeded. This used the same host and already built engines. The standalone compiler generated the same header and the native and Lean checks reproduced.

[Fresh timing samples](results.json) • [Replay charge](charge.json) • [Original trial](../RESULTS.md)

| Stream | Direct47 ns | Tree ns | Median paired saving ns | Tree wins | Tree cells under 16 ns |
|---|---:|---:|---:|---:|---:|
| Returns | 15.875 | 14.629 | 1.346 | 40/40 | 38/40 |
| Mixed | 15.820 | 14.654 | 1.307 | 37/40 | 35/40 |

Across the two trials, 157 of 160 pairs favored Tree. 151 Tree cell medians fell below 16 ns. These are correlated descriptive counts, with no worst-case claim. Additional measured replay cost 18.154 wall seconds and 18.553 CPU seconds. Added to the [local ledger](../bill.json), the observed task processes total 60.493 wall seconds and 61.074 CPU seconds. Charging both replays and all logged development against the repeat's paired savings implies 44.95 billion return steps or 46.29 billion mixed steps before break-even. The analogous original-trial estimates are 45.70 and 45.51 billion. Costs exclude earlier dependencies, uninstrumented work, design and network time as detailed in the [main report](../README.md).

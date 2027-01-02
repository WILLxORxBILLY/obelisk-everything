# Full 77-bit packet on one CPU

[Emitter](packet.py) · [Harness](measure.c) · [Driver](race.py) · [All samples, plans and sizes](timings/results.json) · [One-product address](timings/one.h) · [Small dictionary](timings/symbol.h)

Each function receives a ten-bit key and a three-bit request. It returns the entire 64-bit reply and the inverse-labelled 13-bit packet in two 64-bit registers. No retained private state. Eight layouts by five pinned CPUs with eight rotated samples per cell. Median of cell medians in ns. Function bytes are from nm in the first build. Data counts are logical table bytes or distinct emitted 64-byte vector literals, before linker choices. Code, scalar immediates and data are distinct costs. See also [whole executable](timings/sizes.txt).

| Method | Returns | Mixed | Independent | Function B | Data B |
|---|---:|---:|---:|---:|---:|
| Blueprint 381 scalar | 627.63 | 629.92 | 620.70 | 29584 | no table |
| Lifted 179 scalar | 121.81 | 122.82 | 122.73 | 16951 | no table |
| Earlier prefix tree + return | 14.780 | 14.522 | 9.161 | 1018 | 3904 |
| One-product address + return | 14.107 | 14.138 | 9.331 | 1019 | 3968 |
| Full reply and packet table | 2.875 | 2.435 | 2.575 | 25 | 131072 |
| Raw reply + computed return | **2.426** | **2.207** | 2.282 | 84 | 65536 |
| [Split](timings/split.h) | 3.281 | 3.239 | 1.402 | 82 | 10264 |
| Symbol | 4.323 | 4.326 | **1.379** | 93 | 5572 |

**Where it pays.** Independent queries supply keys uniformly by pseudorandom ten-bit extraction, including inactive keys. This measures throughput. Both compressed programs beat raw64 in all 40 cells. The dictionary saves median paired 0.896 ns and 59964 logical data bytes. When queries depend on the previous output, its extra dependent load loses in every cell. In this setting raw64 wins. The 179 net beats the 381 net in all 120 cells with the same scalar emitter. The one-product address wins 34/40 and 30/40 chained cells against Tree, saving 0.481 and 0.359 ns by paired medians. It wins only 8/40 independent cells. These are descriptive results on one virtual host. Frequencies and layouts vary. They do not establish a generic speedup.

**Padding.** The fixed implementation maps all 231 live keys injectively. Its 13 columns have 256 slots apiece, so 3003 occupied bytes and 325 padding bytes. Another seven vectors copy bits, and three implement index components and admission, giving 62 × 64 bytes total. The one binary product is the encoder's algebraic price. Its physical realization explicitly uses two register lookups and XOR. Another register lookup plus a comparison supplies the domain guard. The low/high decomposition and prefix admission are verified on every input. Explicit loads in the compiled [one](timings/one.asm) and [tree](timings/tree.asm) are checked for fixed addressing. Both also carry a scalar constant for inverse correction, selected by four bits of motion. No assertion about physical side channels.

**Indexed access.** The 5572-byte version needs 1024 class bytes, 231 base words, 1848 tags and 213 four-byte dictionary entries including the three inverse toggles. The 10264-byte version replaces tags and dictionary by 1848 four-byte corrections. Each holds 17 motion bits and three inverse bits, with 12 unused bits charged. The full packet reference stores 128 bits for 77 useful ones. Larger tables are allowed to use the same access as compact tables.

The harness recomputes the inverse from raw edges, checks all 77 bits on all 8192 calls for each executable, then compares checksums incorporating both words. The two earlier 15840-step streams chain the ten-bit reply state from key 5. The third keeps the mixed requests and breaks state dependence. GCC 14.2 -O3 -march=native -falign-functions=64 -std=gnu11, CPython 3.12.14, Linux EPYC 9V45. [Pilot](pilot.json) and [main cost](ledger/race.json) include compilation and measurement. Exit 0. Use PEER at the pinned Blueprint Controller.json, F at raw.bin and a fresh OUT. Run python3 -B race.py 8 in this directory with the paths from verify.sh.

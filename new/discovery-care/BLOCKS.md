# Choosing the feedback horizon has a measured price

[Generator and timing driver](blocks.py) · [Every sample](blocks.json) · [Pair experiment](QUEUE.md)

Extend the two-request jump by composing one more command at a time. For each block length form the vector of destinations from all 231 active starting indices. Merge exactly identical vectors. This is the coarsest global feedback alphabet. Put the byte offset of each distinct vector directly into a 32-bit entry indexed by the raw command word. The offset folds multiplication by 231 into instruction-independent data and replaces the preceding byte class array. All original requests still feed the response computation. There is one dependency from the preceding block's start to this block's start. Work inside each block still includes every command's response.

| Width | Maps | Added jump + offset bytes | Unrolled returns ns | Jump returns ns | Unrolled mixed ns | Jump mixed ns |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 7 | 0 | 1.311 | — | 1.291 | — |
| 2 | 42 | 9958 | 1.213 | **0.700** | 1.225 | **0.710** |
| 3 | 243 | 58181 | 1.272 | **0.571** | 1.281 | **0.898** |
| 4 | 1387 | 336781 | 1.308 | **0.543** | 1.301 | **1.002** |
| 5 | 7852 | 1944884 | 1.471 | **0.701** | 1.501 | **1.156** |

All timings are nanoseconds per request in a queued stream. The common answer and single-step tables cost 16632 bytes before admission. This is a different resource model from the table-free controller. For width four on returns the observed throughput is about 1.84 billion responses per second. It requires four commands to be available. The two-request schedule wins for mixed input. The larger tables are consistent with higher cache pressure on that stream, although no counter experiment isolates that mechanism. The workload, host and pricing of advance availability matter. These are finite comparisons, without a universal optimal block length.

The driver generates C in scratch from [queue.c](queue.c). For all block lengths it verifies every active-state / command-word destination against iteration. It writes and checks each output array on both streams. Benchmark lengths divide 15840. Three rotations of five pinned CPUs, ten rounds each with 32 complete streams. Comparator C flags and hardware as in [the preceding study](QUEUE.md). Widths are tested in the same binary. New table generation for widths 2–5 took 0.029 s including copying input files. Compilation took 0.181 s. Measurements exclude the earlier one-step bank and relation construction. The paired differences in the JSON use width two as reference.

```bash
tmp=$(mktemp -d)
python3 -B blocks.py horizon "$tmp/blocks.json"
```

CPython 3.12.14. Exit 0.

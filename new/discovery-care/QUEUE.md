# Two requests per feedback dependency

[Timing code](queue.c) · [Driver](queue_bench.py) · [All trials](queue.json) · [Table derivation](HORIZON.md)

The next pair needs only the final state of the current pair. Use the 42-class map for this dependency. In parallel use the first command and the incoming state to fetch the first answer and intermediate index. The second command and that index fetch the second answer. The **intermediate index need not precede the next pair**. The original two commands remain available so no answer information is discarded.

This is a memory-based **throughput** experiment with requests available in advance. It does not promise one-at-a-time latency, and the tables are separate from the 185-product program. The loop keeps one byte for the current active-state index. All 793 inactive starts stay fixed with a known output. The harness checks all 65536 initial key and ordered request pair combinations including these, compares the complete output arrays for both live streams and checks the sums. Each timed traversal resets to raw key 5. Both streams have 15840 entries. The pair benchmark requires even length. A trailing single request could use the ordinary step.

| Program | Returns ns/request | Mixed ns/request |
|---|---:|---:|
| Original 65536-byte response bank | 2.195 | 1.965 |
| Compact index and answer | 1.264 | 1.260 |
| Same, unrolled twice | 1.223 | 1.216 |
| Two-request jump | **0.769** | **0.784** |

The jump wins all 15 process medians on each stream versus all three comparators. Median paired improvement versus ordinary unrolling is 0.444 / 0.437 ns. Repeated measurements use one warm host and related workloads. Three rotations of five pinned CPUs, 16 timed rounds per process, 64 complete traversals per round. This experiment stores every output word. The table-free harness checksums them and has a different ABI.

The read-only data for the pair loop consists of 14784 bytes of answers, 1848 single-step bytes, 9702 jump bytes and 64 class bytes. That is 26398 bytes plus 1024 bytes for arbitrary key admission. Benchmark inputs, output buffer and reference values are separate. Storage has a real cache cost. The 42 maps are minimal as global equivalence classes. This does not prove minimal bytes or speed.

```bash
python3 -B queue_bench.py horizon /tmp/queue-replication.json
```

CPython 3.12.14, GCC 14.2.0 -O3 -march=native -std=gnu11 -falign-functions=64, AMD EPYC 9V45. Exit 0.

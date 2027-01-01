# Full logical controller on a scalar CPU

[Builder](machine.py) · [Generated logic](machine/logic.h) · [Benchmark source](measure.c) · [All timing samples](bench.json)

This is a sequential workload starting at the root. Every step consumes the same three-bit request and contributes all 64 response bits to a checksum. The response includes all 47 current answers, success, next ten pins, five committed letter bits and the undo pulse. The next step depends on the last. No extra orientation register is needed. [The independent orientation stress test](ROUTE.md) prices that option separately.

## Storage for the lookup comparison

The full raw table uses 1,024 keys × 8 requests × 8 bytes = 65,536 bytes, including unused keys. The compact closed-loop representation needs just 231 × 16 = **3,696 bytes**. Every reachable state needs its own address because repeated pops reveal the entire word. One byte suffices and is the smallest fixed-width whole-byte address. For each state store

* eight next-state bytes, covering all requests including denials
* one 64-bit descriptor with its current 47 answers, current ten pins, and incoming letter as a five-bit pulse.

A successful step changes the address. Fetch the two descriptors. The next pins come from the new one. The committed letter belongs to the child endpoint, selected by the pop predicate with a binary mask. Clear it when both addresses agree. There is no per-marker branch. The byte numbering is a storage choice with root zero and the rest sorted by raw key. No role ordering is needed for correctness. A separate 1,024-byte entry map is needed for direct admission of arbitrary external keys. It is outside the persistent loop. The closed loop never enters an unused key. This is an ordinary memory method with different costs from XOR and AND. No minimum table-size claim.

## Measured ns per complete request

| Compiled method | All 44 returns and pops | Mixed requests |
|---|---:|---:|
| Earlier split plus routing | 397.07 | 392.45 |
| Slice rank plus routing | 158.91 | 200.35 |
| Wide crossed circuit | 1,581.01 | 1,570.20 |
| Direct 64 KiB lookup | 1.99 | 1.84 |
| Dense 3,696-byte loop | 1.45 | 1.45 |

The dense loop improves on the raw lookup on this run. They use different internal state formats. The wide machine pays for 230 next-state writes and thousands of XORs. The gate reduction cannot predict host performance. The earlier 8 KiB decoder measured elsewhere produced only the 47 static answers. Its timings are not a full-step comparison.

GCC 14.2.0, -O3 -std=gnu11, AMD EPYC 9V45, wall time by CLOCK_MONOTONIC. Each trial traverses 15,840 requests. The first stream repeats every accepted word followed by its full undo, twenty cycles. The second uses the top three bits of the fixed generator in the C source, with reserved requests and denials. Tables repeat the stream 128 times for timer resolution. Methods rotate over 11 measured rounds per stream after warmup. Samples are correlated on one machine. No claim of cross-host significance. Compilation and all benchmark loops are charged separately in the JSON.

Before timing, the harness checks every live state/request pair, including the 230 next-state bits, and both compact logic implementations on all unused inputs. Whole-stream checksums for one traversal agree for all methods. The first harness attempt confused dense indices with atlas row numbers. The assertion caught this. The corrected harness uses an explicit validation-only permutation [ids.bin](machine/ids.bin).

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B machine.py route flow
diff -r machine "$tmp"
python3 -B bench.py "$tmp" "$tmp/timings.json"
```

Use the same pinned environment as [history](HISTORY.md), Linux little endian, Python assertions and C assertions enabled. Exit 0.

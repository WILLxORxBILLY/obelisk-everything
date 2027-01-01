# Independent controller trials and presentation checks

[Timing driver](bench.py) · [C harness](measure.c) · [All measurements](timing-cpu.json) · [Transport](transport_check.py) · [128 receipts](transport_check/transports.json)

All seven nets compile together with GCC -O3 -std=gnu11. Each has one out-of-line function with the same ABI, a ten-bit state, three-bit request and 64-bit response. The harness verifies each function on all 8,192 inputs against the [previous raw response bank](../discovery-marker/machine/raw.bin). It measures streams of 15,840 dependent requests. Every result contributes to a checksum and supplies the next ten pins. Both the exact 44 returns followed by inverse pops and a reproducible mixed stream including denials are tested.

| Program | Changes | XORs | Returns ns | Mixed ns |
|---|---:|---:|---:|---:|
| Prior direct emission | 257 | 1,152 | 290.30 | 284.12 |
| Prior after same XOR pass | 257 | 1,006 | 245.94 | 235.55 |
| Compact overlap repair | 238 | 1,060 | **135.90** | **152.26** |
| Static pairing only | 207 | 1,118 | 226.40 | 220.89 |
| Pair both stages | 191 | 1,258 | 292.31 | 292.30 |
| Joint overlap constraints | 188 | 1,821 | 587.28 | 582.93 |
| Mask basis changes | **185** | 2,235 | 759.97 | 749.65 |

Median of five process medians, each with 14 timed rounds per stream, rotating the function order after warmup. Linux x86-64 AMD EPYC 9V45, GCC 14.2.0, taskset to one CPU per process. One host, one compiler configuration. Timing variability on this host is substantial as documented in the [earlier replay](../discovery-marker/verification/README.md). The 185 program has a higher scalar cost. None of these compares favourably here with the separate memory lookup method. The circuit comparison asks for ten pins with no table lookup.

## Presentations

The [earlier presentation generator](../discovery-orbits/controller.py) permutes and complements ten input pins, permutes all 47 static outputs and shuffles cases. Use its 128 seeds. Recover the canonical frame from only the modified columns and the reference frame of the unmodified bank. Transport the **185-product net** to every presentation, including the encoding of the next state. Test all 64 output columns across all 8,192 input cases in each frame, including every unused input. This is 67,108,864 output-bit comparisons. The permutation oracle enters only after the circuit has been transported. These tests keep request coding fixed. They verify transportation of one certificate, without rerunning synthesis for each seed.

```bash
tmp=$(mktemp -d)
OUT="$tmp/transports" python3 -B transport_check.py .
diff -r transport_check "$tmp/transports"
OUT="$tmp" python3 -B bench.py . "$tmp/bench.json"
```

Use [the same environment](COMPACT.md#reproduce). Both commands exited 0.

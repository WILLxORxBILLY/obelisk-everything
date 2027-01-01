# Mutual exclusion with ten stored bits

[185-product circuit](simplify/rebase.json) · [238-product circuit](simplify/compact.json) · [Proof of the routing minimum](FUSION.md) · [Replay](replay.py) · [Vector figure](compact.svg)

The [previous ten-bit controller](../discovery-marker/ROUTE.md) used 257 binary products. The new circuit uses **185**, a reduction of 72 (28.0%). That is also 50 fewer than the [wide implementation](../discovery-marker/FLOW.md) for the same logical responses. The wide machine additionally maintains internal indicator outputs. This one never builds a persistent 230-bit record. Both linked programs take ten state pins followed by three raw request pins. They return the original 64 bits including next state, success, letter and pop pulses. They require no table reads, supplied dispatch or external role ordering.

![Product counts, CPU distributions and the cost of finding a partition](compact.png)

## Why the saving survives the change of representation

If two terms must be added by XOR, one product can serve both. In binary arithmetic

    pu + qv = (p + v)(q + u) + pq + uv.

Strict exclusion makes a correction vanish. More generally a correction can be read by XOR from wires already computed. The cost of preparing those wires matters. [Lean](Compact.lean) verifies the algebra. The [native fixture](compact/Share.obl) includes failure if a necessary correction is dropped.

1. [Pair routing terms](COMPACT.md) on the existing ten-pin wiring. This gives the fastest measured variant.
2. [Share static directions](PAIRS.md) across slices. Even keeping the old router gives 207 products.
3. [Compile the two stages together](FUSION.md). The resulting routing layer attains 24 products. A dimension and projection argument excludes 23 for **one mixing layer**, even allowing arbitrary pure state and pure request functions. The controller-specific lower bound is a written proof with executable rank checks.
4. [Change coordinates and repair both overlaps](REBASE.md). The final bill is 157 static, four decoder and 24 mixed products. [Recompiling linear operations](LINEAR.md) brings the XOR count to 2,235. There is no proof of a global 185 minimum or a lower bound against mixed cascades.

## What was actually supplied

The [isolated compiler](ANONYMOUS.md) takes the [65,536-byte packed relation](../discovery-marker/machine/raw.bin). Equal answers force a three-dimensional space of input differences, leaving ten independent recoverable readings. The compiler finds the repeated idle slice, 47 invariant outputs and a rank-12 space of changes. The packed programs [185](anonymous/net.json) and [238](shared/net.json) use request-low order. Replay verifies identical gates after input rewiring.

[Native covers, derive, minimum repair and force](NATIVE.md) check recovery, a discovery decision on 90 pairs and the complete 185-product program. All 524,288 response bits agree, including silent transitions, undo, denials and unused codes. [Transport](CPU.md) verifies 67,108,864 bits across 128 presentations with fixed request coding. It transports one program rather than synthesizing 128 programs.

The answer relation, binary encoding and [product convention](../discovery-marker/README.md) are inherited. The compiler supplies the split language, sparse basis heuristic, search procedure, dimension specializations and tie handling. The original foundations alone have not been shown to select those choices or their prices. The result concerns this logical controller.

## Charge discovery to the new circuit

[Shared discovery](DISCOVERY.md) cuts split comparisons from 465,706 to 28,501 while preserving all 968 scores and the exact 238-product circuit. It spends additional memo storage. The [timed run](timing.json) took 1.545 s for that direct search, 0.392 s shared, and 3.479 s for the isolated 185-product synthesis. These are separate measured subprocesses with startup and checks.

The **entire prepared replay** took 29.462 s wall, 29.582 CPU seconds, with peak child RSS 2,755,552 KiB. This includes both isolated paths, the other synthesis experiments, two Lean files, native checks, transport, C compilation and CPU trials. Charge all of it solely to the new implementation. For a saving of d nanoseconds per dependent request the break-even volume is 29.462 billion divided by d. The baseline gets its XOR pass for free.

| Trial set | Stream | Prior 257 ns | New 238 ns | New 185 ns | 238 break-even |
|---|---|---:|---:|---:|---:|
| [First](timing-cpu.json) | Returns and pops | 245.94 | 135.90 | 759.97 | 268 million |
| First | Mixed | 235.55 | 152.26 | 749.65 | 354 million |
| [Repeat](repeat-cpu.json) | Returns and pops | 220.79 | 123.03 | 730.96 | 301 million |
| Repeat | Mixed | 223.19 | 125.48 | 740.72 | 302 million |

The 185-product circuit never recovers its cost on these scalar timings. Even the 238-product result depends on the [host and harness](CPU.md). A memory lookup was faster in the earlier study. The measurements exclude toolchain installation, inherited work to obtain the relation, exploration and failed attempts, authoring, model inference, plotting and publication. The [earlier cold build](../discovery-cost/cold.json) alone cost another 250.509 s. Adding that as an estimate multiplies the above thresholds by about 9.5. No total historical or machine-independent cost is claimed.

## Reproduce

Use a clone containing the earlier pinned objects, little-endian Linux, CPython 3.12.14, Lean 4.15.0, Cargo, Swift, GCC 14.2.0, taskset and Matplotlib 3.10.8.

```bash
cd new/discovery-compact
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
python3 -B replay.py "$build"
python3 -B figure.py
sha256sum --quiet -c SHA256SUMS
```

Replay checks 51 artifacts byte for byte, compares generated C source hashes and stream checksums and writes fresh timings in scratch. The isolated generators receive only selected source files and the relation in a clean directory. This tests input separation without OS sandboxing. The plot uses the two archived trials so that independent runtime variation does not change the figure.

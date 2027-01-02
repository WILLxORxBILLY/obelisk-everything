# Nonlinear reconstruction of the ten-bit controller

[Build from the relation](kit/README.md) · [C header](final/tree.h) · [Proof of width](WIDTH.md) · [Encoder separation](BOUNDARY.md) · [Time trials](RESULTS.md) · [Native and presentation checks](NATIVE.md) · [Cost ledger](bill.json)

**14.108 ns returns and 14.102 ns mixed**, versus 15.435 and 15.450 for the recompiled 47-feature baseline. Tree won every matched cell against it in the original trial. 78 of 80 cell medians were below 16 ns. The code returns all 64 bits for all 8192 inputs, including silent, idle, undo, rejected and unused cases. This preserves the [full contract](../discovery-marker/ROUTE.md) with ten persistent state bits. No additional cached state or input-indexed memory loads are used by Tree. Allow input-indexed memory and the raw 64 KiB table is much faster here.

**[Detached GitHub replay](repeat/README.md)** measured 14.629 and 14.654 ns. Both studies together favor Tree in 157/160 pairs. Logged costs including the second replay are 60.493 s.

![Every matched timing pair](pairs.png)

## What the answers require

1. From the raw relation, find request pins by reply collisions, the repeated request slice and the copied state. Use other to subtract the copied key. Retain the **entire tuple** of residual replies as demand. Two keys may share a message exactly when each retained reading plus the message gives a single answer at every request. This is the [original covers rule and its sources](WIDTH.md).
2. The [prior 47-bit bound](../discovery-free/QUOTIENT.md) is sharp for a linear readout. Delete that condition and the very same six high pins need **four** extra bits on live keys. Choosing a different six needs **three**. Give all ten pins to an arbitrary decoder and the extra-bit minimum is zero. None of those numbers pays for decoding.
3. A meaningful alternative disallows raw pins at the residual decoder. There are 230 live response classes plus zero. **Eight bits** suffice and are necessary. Even then a linear or affine sender needs **nine** on live inputs, and ten on the full domain. The [104 allowed differences](BOUNDARY.md) contain no nonzero plane. The minimum product depths from raw pins are three on live slices and four on the full function.
4. [The first attempt](PILOT.md) needed two serial register lookups. It lost. Grouping identical correction bits independently per request [replaces the second lookup](COPY.md) with copying and selection. [One prefix split](EXACT.md) gives the exact partition without a 1024-entry memory map. Tree evaluates a speculative index plus a separate validity mask and applies validity late. The theorem counts information, not the physical number of wires or bytes. In particular the fast code uses thirteen padded byte columns and 61 distinct vector literals. It does not compress the entire controller into eight bits.

The frame and native operators do not uniquely dictate the workload, state encoding, clock, binary alphabet, family of prefix layouts, bank order, bit packing, CPU target or search procedure. These were supplied. The partition and lower bounds follow from the demand under stated assumptions. The [two-file compiler](kit/build.py) consumes no selected mask, existing gate program, features, dispatch roles, learned weights or lookup entries. The emitted logic is an upper bound. Whether fewer register constants or a smaller binary change circuit achieve the same speed is open.

## What discovery cost

[Recompute the bill](bill.py) from the child ledgers using the median **paired** savings of 1.324 and 1.329 ns per step. Assume Direct47 is already deployed. Charge the full indicated amount to Tree only. Break-even is floor(wall seconds × 10⁹ / saved ns) + 1.

| Charge | Seconds | Returns steps | Mixed steps |
|---|---:|---:|---:|
| Repeat selected search from raw, emit, compile and check | 0.491 | 371.2 M | 369.7 M |
| Logged work through local replay | 42.339 | 31.98 B | 31.85 B |
| Also charge [prior cold build and marker replay](../discovery-marker/README.md) once, illustrative | 306.101 | 231.23 B | 230.30 B |

The middle row includes the first row, failed fixture drafts, a rejected padding implementation, pilots including losers, the paired study, proofs and native checks, a packaging failure and the full successful local replay. Each was a separate process run. The local replay repeats builds and tests. Recorded CPU 42.521 s, largest child peak 681824 KiB. The compiler itself searches 210 splits. The independent width audit examines 1024 masks twice. The price of finding the method is incompletely observed. Exploratory shell probes, human or model design work, hydration, earlier research history, publication and subsequent remote checks are outside that subtotal. The cold estimate is a scenario, not an exhaustive historical total. No time break-even exists versus the faster raw table on these samples.

## Reproduce

For a deployment build follow [kit](kit/README.md). For full validation use the [pinned environment](../discovery-free/README.md#replay) and Git history. CPython 3.12.14, GCC 14.2.0, Lean 4.15.0, Matplotlib 3.10.8, NumPy 2.3.5, GNU objdump and taskset on Linux x86-64 with BMI2, AVX-512 BW/DQ/VBMI and GFNI. From the repository root run

```bash
cd new/discovery-nonlinear
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
bash verify.sh "$build"
```

[Replay](verify.sh) checks hashes, regenerates the standalone compiler, compares its header, repeats both proofs and native receipts, verifies all 128 transports, rebuilds every timing candidate, compares all headers and standalone assembly, and recreates the plot. Fresh measurements go to the printed scratch path. The [local replay](ledger/local-replay.json) exited 0. Portable header SHA-256 is in the [kit instructions](kit/README.md).

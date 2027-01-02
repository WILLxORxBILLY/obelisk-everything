# Unfreezing the six products

[181 / 989 Boolean program](re/net.json) · [Compiled 181](match/cut181.h) · [Direct 47-feature implementation](direct47/direct.h) · [Repair proof](FREEDOM.md) · [Measurements](MATCH.md) · [Raw synthesis](REBUILD.md) · [Replay](verify.sh)

The [old controller](../discovery-care/README.md) used 185 binary products and 998 binary XORs. The new one uses **181 products and 989 XORs**. Every state and request retains all 64 response bits. The [contract](../discovery-marker/ROUTE.md) includes unused states, silent operations, rejection, undo and both idle codes. Use one C header in one translation unit. Call `obelisk_step(x,a,NULL)` for a ten-bit state and a three-bit request. The next state is `(reply >> 48) & 1023`.

![The gate frontier and the results of the eight-way direct timing comparison](execution.png)

## What broke the obstruction

The old [2k theorem](../discovery-care/REPAIR.md) remains true for the frozen speculative wires. Before the command products, allow the k removed products to take new values and let the downstream computation change. Require the static output span at that boundary. The minimum falls to **k**, for every subset of the six sites. There are [exactly 2²² qualifying shared factors](FREEDOM.md) for replacing all six with the old partners. Two exceptional states suffice to change all six products. No operand of the new product program covers every active call. The [native checks](LOW.md) verify each bit and the [presentation test](native/transports.json) checks 67,108,864 bits across 128 equivalent presentations of the program.

The gate reduction itself comes from returning to the [unsplit basis](FIRST.md), reaching [184 / 998](NEXT.md), proving [15 products necessary and sufficient](MINIMUM.md) for the sparse decoder, and [changing conditional operand pairs](REFIT.md). The linked notes also retain [181 before the guard change](THIRD.md) and [lower-product alternatives](LOW.md). The 179 / 1101 alternative spends 112 more XORs than 181 / 989. None of these is a global minimum claim.

## What made execution faster

* [181 / 989 compiled](CUT.md) uses 58 coordinates derived from its product interface, with eight byte columns in register constants. It took [18.20 and 18.08 ns](MATCH.md) versus 24.65 and 24.56 for the earlier 185 EarlyMask. Both workloads use one dependent request at a time. The same compiler brings 185 and 238 near 18 ns too.
* [Direct synthesis](QUOTIENT.md) discards the internal product interface altogether. The conditional linear minimum is 53 features without raw pins and 47 extra features when pins are available. The 47 version took **16.12 / 16.42 ns**. It needs six 256-byte feature columns plus other constants. These feature counts describe a different implementation and carry no scalar product claim.
* Both paths perform state-indexed selections from fixed register tables, without an address into a response bank. These results are on a single AMD EPYC 9V45 with specific compiler flags, data and workloads. No universal speedup, table-free timing record, host-bank implementation or physical energy result is implied.

![The exceptional parity at command five](witness_map.png)

[Four keys](WITNESS.md) give a minimum-size parity obstruction. The old idle answers and the pins lack exactly one linear direction. Eight individual pop-response bits can each supply it. The checker tries all 512 choices. [Native force](witness/Readout.obl) checks the complete conditional readout on active keys.

## Paying for discovery

| Path | Measured elapsed | Conditional payback against ready 185 EarlyMask |
|---|---:|---:|
| [Selected scalar synthesis](ledger/bill.json) + [native test](native.json) + [matched timing](match.json) | 204.46 s | 32.1 / 32.4 billion calls |
| [Direct 47 from raw through checked shared library](deployment.json) | 0.518 s | 59.6 / 61.2 million calls |
| Direct 47 with independent proof and eight-way comparison | 10.012 s | 1.15 / 1.18 billion calls |

Divide the named costs by each [paired saving](race/results.json) using the matching comparator and run. Against the recompiled 185 the 181 implementation shows no consistent lead. Payback for that comparison is unestablished. The exploratory scalar jobs alone used [882.37 CPU seconds](REBUILD.md), including alternative seeds. This overlaps the selected trajectory. Earlier historical work, unmetered probes, unsuccessful invocations, development, toolchain installation, publishing, rendering and replication remain outside these totals. No complete historical cost is known.

The original force semantics validate the finite demands. The controller relation, binary interface, definition of the readout, compiler families, resource metric and test workloads are supplied. The gate path also retains experimental search lengths, prefix choice and seeds. The direct compiler recovers the feature space from the raw bytes. No result here forces these engineering choices from ontology alone.

## Standalone deployment and replication

[Two-file build](standalone/README.md) uses only Python standard-library code, GCC and the raw bytes. A successful isolated process took [0.413 s](standalone.json) including compilation and 8192 checks. The header and coordinate files matched the research implementation exactly. The [detached checkout](repeat/README.md) reproduced the performance separation on both streams.

## Replay

Use the [pinned environment](../discovery-speed/README.md#replay) including Git history for the pinned objects. Linux x86-64 with AVX-512 BW and VBMI, GFNI, BMI2, taskset, CPython 3.12.14, GCC and g++ 14.2.0, Lean 4.15.0, Cargo, Swift and Matplotlib 3.10.8. Enable assertions. From the repository root use

```bash
cd new/discovery-free
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
bash verify.sh "$build"
```

Use `bash verify.sh "$build" --short` to skip the selected long optimizer rerun. It still checks all stored plans, repeats the sparse and guard discovery, product substitutions, native and Lean checks, direct discovery, standalone ABIs, both main timing runs and plots. Timings are written in scratch. [Lean](Interface.log) verifies three generic implications without axioms. Rank and finite minimality checks are separate executable calculations. See [execution SVG](execution.svg) and [witness SVG](witness_map.svg).

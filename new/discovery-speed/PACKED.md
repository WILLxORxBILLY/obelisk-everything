# Evaluate one request at a time with fixed byte matrices

[Compiler](packed.py) · [Generator and timer](trial.py) · [Generated C](packed/logic.h) · [All trials](packed/cpu.json)

Follow dependencies from the raw pins through the flattened circuit. Its products confined to either five-pin group or the three command pins are functions of that single group. Read each of the three banks as one-hot via a variable register shift. Expand every pure reading in that indicator basis by evaluation. Replace subsequent parities by linear maps over the indicators and preceding product results. This realizes the decoder by shifts, including unused indicator positions. The scalar product count refers to the source Boolean program. The x86 instructions have a different resource convention.

Each byte of a linear map is the XOR of 8×8 binary matrices applied to input bytes. One AVX-512 GFNI instruction applies eight independent such matrices in separate 64-bit lanes. A fixed byte permutation places the inputs, the rows are reversed to follow Intel bit numbering and a tree of ternary or binary XORs reduces the outputs. Only the low byte of each lane is used. Intersect two packed vectors for up to 64 logical products. No answer lookup, data-dependent memory address, stream batching or additional persistent state. The coefficients occupy real storage. See the operation and constant counts in the trial file.

The same [C harness](../discovery-compact/measure.c) validates every bit on the full cube, then feeds back the ten next pins and checksums all 64 bits. GCC 14.2.0 -O3 -march=native -std=gnu11, AMD EPYC 9V45. Five pinned CPU processes, ten trials per program per stream per process, interleaved. Median of process medians in ns per request.

| Source | Returns | Mixed |
|---|---:|---:|
| 238 scalar | 122.24 | 123.48 |
| 185 scalar | 443.04 | 434.68 |
| 238 packed | 36.82 | 36.62 |
| 185 packed | 35.15 | 35.28 |
| 182 packed | 33.93 | 34.14 |

A preliminary run used a pipe to head and printed only the start of a single CPU trial. The full trial above supersedes that smoke test. Small timing differences require replication. Only 185 and 182 from [the new search](FIRST.md) are used here. The 238 comparator is [the earlier isolated program](../discovery-compact/shared/net.json).

From this directory with AVX-512 VBMI, BW, GFNI, BMI2, GCC, taskset and Python 3.12.14, exit 0

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -B trial.py
cmp "$tmp/logic.h" packed/logic.h
```

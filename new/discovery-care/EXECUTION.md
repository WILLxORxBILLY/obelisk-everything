# Full-response verification and timing

[Standalone 185 / 998 C code](native/step.h) · [Rust force](native/Whole.obl) · [Transport](native/transports.json) · [Trials](timing/results.json)

The [checker](native.py) uses the pinned Rust engine on all 64 response judgments, verifies the compiled C routine on all 8192 calls and transports the program to [128 earlier presentations](../discovery-compact/CPU.md), checking every output bit including next-state encoding. This is certificate transport. Input state is a ten-bit integer, request is 0–7 and the reserved pointer is null. Use the header in one translation unit.

The [timing driver](timing.py) uses the previous exact C harness and the same five-build design. Timed values are ns per dependent request. Each entry is a median of 25 build/CPU medians of ten interleaved rounds, each with 15840 feedback steps. Each build rotates the source order. All stream checksums agree across variants.

| Source and packed schedule | Returns | Mixed |
|---|---:|---:|
| Previous 238 direct | 29.33 | 29.01 |
| Repriced 238 slim | 30.89 | 31.14 |
| Repriced 185 slim | 28.23 | 28.24 |
| Repriced 238 Split | 28.06 | 27.83 |
| Repriced 185 Split | 27.87 | 27.28 |

Against repriced 238 Split the paired median savings were 0.497 / 0.592 ns, with 16 / 21 wins in 25 cells. The small advantage here is sensitive to timing noise. Against the previous 238 direct they were 1.76 / 2.09 ns with 24 of 25 wins on returns and 25 of 25 on mixed. The first driver invocation used an obsolete summary key after the trials. The corrected run above is the complete reproducible result. Only this host and compiler were tested. These packed linear layers can erase scalar XOR differences.

Use the [prepared runtime](../discovery-speed/README.md#replay) and the following commands in this directory. GCC 14.2.0 with -O3 -march=native -falign-functions=64 -std=gnu11 for timing, AMD EPYC 9V45, CPython 3.12.14, exit 0.

```bash
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang" CORE="$build/finite"
export PYTHONPATH=../discovery-speed:../discovery-compact
tmp=$(mktemp -d)
OUT="$tmp/check" python3 -B native.py finals/ext3/net.json ../discovery-marker/machine/raw.bin
diff -r native "$tmp/check"
OUT="$tmp/timing" python3 -B timing.py finals
cmp timing/logic.h "$tmp/timing/logic.h"
```

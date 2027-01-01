# A 58-bit interface discovered from wire behavior

[Linear compiler](cut.py) · [Full samples](cut/cpu.json) · [Generated programs](cut/logic.h) · [Repriced 181 with no sufficient operand](guard/g7/net.json)

Three concurrent 42000-round dual runs on [the changed 181 / 1005 program](FREEDOM.md) resulted in 1005, 1005 and 1004 XORs for seeds 1, 3 and 7. Their times were 44.826, 44.637 and 45.133 wall s, with 0.408 s for symbolic and truth validation. Even the 1004 program has no product operand covering all active requests. This breaks the positional assumption of the previous compiler.

## Reopen the cut

Classify every product by all its values. Check whether it depends only on state, only on the command, or both. There are 149, 4 and 28 such products in the new circuit. Flatten all parity wiring. Check that no mixed product feeds any mixed operand. This test derives simultaneous execution even if the original serialization suggests sequential work. Find the idle identity from repeated command slices, subtract it, and test all 252 ordered five-plus-five partitions of the state for the [prefix property](RANK.md). Six qualify. Choose the lowest mask.

On the 231 active keys, take the state part of each mixed operand and the state part of each of the 64 direct output expressions. The operands have binary rank 46. Direct contributions have rank 52. Their joint rank is **58**. Thus the two maps share 40 directions. A homogeneous linear reconstruction requires at least 58 state-dependent bits, since the reconstructed row space cannot exceed the input dimension. A reduced basis reaches 58. This is a lower bound for this exposed interface with homogeneous linear reconstruction. It does not limit a nonlinear map or a compiler free to choose a different cut.

Pay for 58 coordinates as eight state-indexed byte columns padded to 256 entries, **2048 bytes**. Several basis coordinates can coincide with individual output terms. Neither the full reply nor the complete static word is fetched. The program selects bytes from fixed register constants, computes both maps with GFNI, evaluates all 28 mixed products, applies the final linear map, masks the delta on inactive keys and restores the identity. Constant indices in the machine code and state-dependent register selection differ from a model forbidding all tables. The 181 / 997 and the changed 181 / 1004 have the same interface rank.

| Pilot, ns per dependent request | Returns | Mixed |
|---|---:|---:|
| Prior 185 EarlyMask | 26.78 | 25.44 |
| 181 / 997 Rank | 18.89 | 18.79 |
| 181 / 997 Cut | **18.77** | **18.21** |
| 181 / 1004 Cut | 18.80 | 18.30 |

Five CPUs, eight rounds per variant per CPU, 15840 calls per round. AMD EPYC 9V45, GCC 14.2 -O3 -march=native -std=gnu11, CPython 3.12.14. Time from stored programs for compilation, checks and timing was 1.523 s. Use the setup in [FIRST](FIRST.md). Exit 0.

```bash
for i in 1 3 7; do
  OUT="$d/g$i" python3 -B ../discovery-care/edit.py freedom/smallNet.json "$F" "$d/dual" "$i" 42000
  diff -qr guard/g$i "$d/g$i"
done
OUT="$d" python3 -B ../discovery-care/certify.py freedom/smallNet.json "$F" "$d"/g{1,3,7}
OUT="$d/cut" python3 -B cut.py
cmp cut/logic.h "$d/cut/logic.h"
```

# Combine the last two sets of product operands

[Source](early.py) · [Generated C](early/logic.h) · [First run](early-first.json) · [Repeat](early/cpu.json)

The [first packed compiler](PACKED.md) waited until every input to a layer was available. For any later operand z = P(x) + Q(m) with m the preceding layer and P,Q linear, P(x) is independent of m. Compute both sides of all these early contributions together with the preceding layer's own operands. They fit in two groups of 32 bits. Multiply the halves, finish Q and combine the halves again. The final vector AND recomputes the middle positions in spare bits. That work is included in the instruction cost. The code also shares each byte broadcast across all linear readings, even for sparse groups. This avoids most permutations.

| Packed source | GFNI | Vector XOR2 + XOR3 | Byte shuffles | AND | First returns / mixed ns | Repeat returns / mixed ns |
|---|---:|---:|---:|---:|---:|---:|
| 238 | 80 | 6 + 33 | 34 | 5 | 30.44 / 32.52 | 31.22 / 32.27 |
| 185 | 77 | 5 + 33 | 28 | 4 | 28.67 / 28.80 | 30.53 / 30.22 |
| 182 | 78 | 4 + 34 | 27 | 4 | 28.86 / 29.25 | 29.87 / 29.34 |

Counts are vector source expressions plus two half swaps, three decodes and extraction, before compiler optimization. Dense fixed matrices do substantial linear work. A vector instruction is not a binary gate. The first and repeat trials have six rounds per CPU per stream and use the [previous protocol](PACKED.md). Both verified the whole domain. Some individual CPU medians reverse the ordering.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -B early.py
cmp "$tmp/logic.h" early/logic.h
```

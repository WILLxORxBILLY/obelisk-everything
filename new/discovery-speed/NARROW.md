# Move the idle output past the matrix

[Source](narrow.py) · [Two-nibble schedule](final.py) · [Schedule comparison](narrow/cpu.json) · [Generated C](narrow/logic.h)

The all-key contract makes 19 unused high masks look indispensable. The unchanged next state still has to appear on a rejection. Evaluate the source net on all eight request slices and locate the unique repeated reply. Recover the offset where every state pin is repeated exactly. Subtract this entire identity map by XOR at that position and restore it with a single shifted register XOR at the end. Take the union of the remaining high columns used by the linear maps, excluding raw pins already consumed directly by the six restorations. Only 13 coordinates remain. Extract them from the one-hot word using a constant BMI2 mask. There is no address into a table of answers.

The intermediate and final layers of the new source have 28 and 6 products. Six restorations share one operand and take raw state pins as the other. Move those out, leaving 28 operand pairs. Four spare positions in each half of a 64-bit vector can hold the repeated factor. Use an AND with four raw bits in one nibble and two in the other. The two byte positions now feed the final corrections directly. All mask positions and operand identities are checked from the graph. The compiler family and its matching rule remain supplied.

| Source | First mixed positions | Byte permutations | GFNI | Vector XOR2 + XOR3 | Vector AND |
|---|---:|---:|---:|---:|---:|
| 238 slim | 158 | 33 | 72 | 6 + 29 | 5 |
| 185 slim | 103 | 26 | 70 | 6 + 29 | 4 |

Vector source counts also incur scalar decoding, packing, shifts, one half swap, output extraction, memory and the compiler's choices. This is the same 185-product, 1194-binary-XOR source as the [audit](AUDIT.md). The packed execution uses a different physical cost model. The [first comparison](preliminary.json) had the 238 direct program ahead of 185 direct on both medians. In the full schedule trial, 185 slim ran in 26.94 / 26.70 ns and the best 238 schedule ran in 27.85 / 27.91 ns (returns / mixed). These are development timings. A [separate earlier pair](fuse-pair.json) uses the pre-audit 1212-XOR source.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -B narrow.py audit
cmp "$tmp/logic.h" narrow/logic.h
```

Same platform and [verification protocol](PACKED.md), 18 timed rounds per CPU per stream. Exit 0.

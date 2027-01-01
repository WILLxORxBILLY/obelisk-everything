# 128 complete presentation tests

[Code](presentations.py) · [Receipts for every seed](presentations/presentations.json) · [Earlier test definition](../discovery-orbits/controller.py)

Use the identical 128 combinations of row shuffling, wire permutations, independent input complements and output permutations as the earlier test. The canonicalizer receives just the altered columns. The minority side of each input is unique on 231 cases. The first output weight for which intersection totals break all remaining ties is 23. Sorting the ten signatures fixes the input coordinates. The resulting row order fixes distinct output truth columns. This is the [previous frame argument](../discovery-orbits/README.md) applied to all answers.

All 128 presented banks are different and normalize to one bank. The selected compiler searches the cuts once after normalization. Its cost in that coordinate system is 208 changes, 1,082 XORs and depth 27. Each transported net restores the presentation and passes all 47 outputs over all 1,024 inputs including denied keys. The restored costs are 208 changes, 1,084 through 1,091 XORs and depths 27 or 28. The [direct archive emission](TENSOR.md) uses a different order for linear operations and is smaller in XORs. These are finite checks of the compact answer compiler. The [history construction](SYMMETRY.md) separately tests all 144 transports of the six roots under role permutations, without using any code layout.

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B presentations.py
diff -r presentations "$tmp"
```

Same environment as [history](HISTORY.md), exit 0.

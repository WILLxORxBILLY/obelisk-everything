# Reprice the XOR wiring

[Linear pass](simplify.py) · [Results](simplify/results.json) · [185-product net](simplify/rebase.json) · [238-product net](simplify/compact.json)

Every product operand and every final output can be written as a parity over primary inputs, constants and earlier products. Flatten to this representation, then repeatedly factor a most frequent pair of terms. Emit the resulting expressions in dependency order, combining the shallowest signals first. The pairing order is an engineering heuristic. No nonlinear work is hidden. Even if a product count is unchanged, recomputing all parities is charged as synthesis.

| Complete raw controller | Product | Binary XOR | Depth |
|---|---:|---:|---:|
| Previous ten-bit, direct | 257 | 1,152 | 34 |
| Previous ten-bit, same pass | 257 | 1,006 | 32 |
| Pair just the dispatcher | 238 | 1,060 | 30 |
| Pair just the static part | 207 | 1,118 | 35 |
| Pair both with one last-letter product | 191 | 1,258 | 38 |
| Joint selection of required overlaps | 188 | 1,821 | 42 |
| Change mask basis as well | 185 | 2,235 | 40 |

At equal positive cost for individual gates the recompiled reference costs 1,263 gates, the 238-product implementation 1,298 and the 185-product one 2,420. If charging products alone, 185 wins. The 238-product version is shallower than all other entries here. Costs are for ten persistent bits, three raw request bits and all 64 logical outputs. The [wide implementation](../discovery-marker/FLOW.md) carries 230 stored bits and 4,986 XORs in its original emission. Storage and depth matter independently. No global Pareto classification is inferred.

The 191-product alternative reads pop letter 3 by multiplying the two low last-letter bits. Only a pop-eligible state with last-letter code three has both low bits set in the response. The column is taken from the current answer before request gating. The rest of the method is [the output-basis search](FUSION.md). The 207-product version reuses the previous compact dispatcher directly.

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B simplify.py .
diff -r simplify "$tmp"
```

The [pinned environment](COMPACT.md#reproduce) is required. CPython 3.12.14, exit 0. All 64 output bits of all six recompiled programs were checked on the complete 8,192-case domain, including denials and unused inputs.

# Let every later product vote on the exposed directions

[Optimizer](sparse.py) · [Receipts](sparse/bill.json) · [183 products](sparse/min.json)

Flatten at the products. Give each state mixture a column z with one bit for every downstream product operand and every output using it. Include the restoration and routing demands in that column. A term with mask h and local reading f then contributes h f z to the simultaneous demands. Strip the original corrections first.

For a gate i with one or two mask endpoints choose a vector u expressed at **every** endpoint as a sum of other incident directions. Replace zᵢ by zᵢ + u. At each endpoint add that endpoint's fᵢ to the local coefficient of each term used to express u. The extra contribution h fᵢ u appears twice and cancels. All later operands are therefore preserved simultaneously. The other endpoints of those terms stay unchanged. The move even works when the selected subsets differ between the endpoints. Restore both pure corrections after changing basis.

Try individual and pairwise sums of the computed intersection basis, excluding self-use. Minimize a surrogate comprising direction weights, smaller complemented local weights and minimum overlap sizes. This integer strictly decreases on accepted steps. Then choose affine representatives, recompile with the earlier shared XOR pass and verify every response bit. The surrogate differs from true binary gate count.

| Products | Before XOR | After XOR | Tested edits |
|---|---:|---:|---:|
| 185 | 1612 | 1519 | 43382 |
| 182 | 1739 | 1474 | 28405 |
| 183 | 1551 | 1409 | 28900 |

The optimizer assumes the measured two-bank topology and product boundary of the [initial circuits](FIRST.md). The verifier runs exhaustively after reconstruction. CPython 3.12.14, exit 0.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -B sparse.py ../discovery-marker/machine/raw.bin
diff -r sparse "$tmp"
```

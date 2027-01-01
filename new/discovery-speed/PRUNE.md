# Which parity must survive?

[Derivation](derive.py) · [Deletion test](prune.py) · [Search receipts](derive/proof.json) · [184 products, 1224 XORs](derive/min.json) · [185 products, 1342 XORs](derive/equal.json)

Begin from the packed response. Use each auxiliary family in [the search](FIRST.md) and stop at the first visited shear prefix satisfying the supplied 185 product budget. Reprice the linear work by [joint direction changes](SPARSE.md) and [retaining useful sums](BOUNDARY.md). Now remove even the supplied XOR graph. Keep the *values* of its signals as the candidate vocabulary, the product order, the two operands of every product and the outputs. Treat each product result as a fresh variable. This last restriction declines to exploit Boolean identities among different products.

**Decision procedure.** Build all triangles of distinct nonzero candidate values with x + y = z. Any two determine the third. Seed the closure with the primary inputs and unit. Saturate the triangles, refusing the proposed deletions. If the next product lacks an operand, stop with failure. Otherwise add its result and repeat. After the last saturation require every output. This succeeds exactly when the vocabulary suffices in this fixed-order model. A successful trace gives a program by following first discoveries. Conversely induction on any permitted program places every one of its wires in the closure at its phase. A failed deletion stays failed after any further deletions by monotonicity. The selected deletion order is supplied. There is no cardinality optimum claim.

| Products | Initial | Sparse | Boundaries | After deletion | Triangles | Probes |
|---|---:|---:|---:|---:|---:|---:|
| 184 | 1510 | 1401 | 1261 | 1224 | 1449 | 681 |
| 185 | 1612 | 1519 | 1380 | 1342 | 1630 | 776 |

Both packed-input circuits are verified on every response bit. They have 164 and 282 more binary XORs than the earlier 238-product source. The search assumes a five-plus-five cut and the specific decoder shape when rebuilding. The mask split and missing predicates are recovered from the response. The direction edits, tie order, choice of language and threshold are engineering decisions.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-compact OUT="$tmp" python3 -S -B derive.py ../discovery-marker/machine/raw.bin
diff -r derive "$tmp"
```

CPython 3.12.14, exit 0.

# Fifty shared products inside the static controller

[Programs](pairs/) · [Construction](pairs.py) · [Native full-cube test](pairs/Apply.obl) · [Pair allocations](pairs/plans.json) · [All lower bounds](pairs/bounds.json)

The previous [rank compiler](../discovery-marker/TENSOR.md) assumed every mask slice had to be available separately. The joint controller only requires the **sum**. Eliminate that stronger demand. The result computes every one of the 47 static bits on all 1,024 keys with 158 products, down from 208. Even with the entire previous raw dispatcher left unchanged, this makes a ten-bit controller with **207** products, fewer than the wide controller's 235.

## Where the second exclusion comes from

Fix a split of the ten pins into mask and local coordinates. Each occupied mask pattern has an indicator h_i. At most one indicator holds, including on unused keys. For each mask form the output vectors over every local pattern, subtract a constant row by XOR and take the span U_i of the differences. Include the zero output on absent patterns. Each basis vector z of U_i costs one product h_i a, where a is its Boolean coefficient as a function of the local pins. The constant is reconstructed from h_i. Every local reading including arbitrary products of local readings is already in the paid local span.

Whenever the **same** nonzero output vector z can be chosen in two bases, use

    z (h_i a + h_j b) = z ((h_i + b)(h_j + a) + ab).

Here z distributes a scalar by wiring. The term ab is a local reading computed by XOR. Only one product is left. Joint availability of all local readings matters. Treating this overlap as a new generic AND would erase the gain.

## A matched bound on the entire declared family

Let D_i be the sum of the intersections U_i ∩ U_j for j different from i. Each shared product consumes an independent direction of D at both endpoints because each mask uses a basis. Thus at most floor(sum dim D_i / 2) products can be saved. This bound requires no proposed basis, matching or order.

The constructor grows independent shared directions simultaneously. For a pair with common space W a new direction exists iff neither current span contains W. Two proper subspaces cannot cover W. The implementation finds one vector outside each and uses their sum when necessary. Independent shared lists extend to bases by adding original row directions. Cyclic orderings in both directions are tried until the lower bound is met. The order is supplied search work, irrelevant to certification. Every emitted binding is verified on the full cube.

| Mask pins as bitset | Local basis | Mask plan | Slice rank | Sum of shared dimensions | Paired | Restore repeated outputs | Total |
|---|---:|---:|---:|---:|---:|---:|---:|
| 527 | 26 | 18 | 158 | 100 | 50 | 6 | 158 |
| 525 | 57 | 11 | 145 | 123 | 61 | 6 | 158 |

Both choices attain their bounds independently. The [audit](pairs/bounds.json) covers every one of the 1,024 partitions on both the original and the repeated-bit transformed bank. The compiler first obtains a witness from the prior partition. Audit field 0 is a lower bound, field 1 the mask and field 2 the stopping stage. Stage 0 charges just the full local basis. Stage 1 adds the restoration fee, half-rank rounded up and a dimension bound for masks (independent indicators minus the mask input rank). Stage 2 uses the exact price of the specified mask recursion. Stage 3 includes the intersection bound. Stop early only if the lower bound already exceeds the witness. The two minimum entries are exactly those in the table.

The theorem applies to this compiler with separate charged mask preparation, full local preparation, the two stated input transformations, separate restoration, one basis per mask and shared output vectors paired at most once per incidence. It does not bound arbitrary circuits, basis redundancy, simultaneous fusion with the decoder or other transformations. The 527 emission costs 1,291 XORs at depth 28, versus 1,044 at depth 26 previously. Static and routed product prices cannot simply be added across different wire banks. Some free predicate overlaps are lost when the slices are no longer available individually.

## Replay

With [the same tools](COMPACT.md#reproduce) run

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B pairs.py
diff -r pairs "$tmp"
```

CPython 3.12.14, exit 0. Both nets were evaluated directly over all keys and passed full dispatch over 8,192 inputs each. For the 527 net the 47 outputs are also checked by native force. The rank calculation and argument are independent of the native judgments.

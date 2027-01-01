# One change per undirected edge

[Lean](Flow.lean) · [Log](Flow.log) · [Native force](flow/Edge.obl) · [Construction](flow.py) · [Summary](flow/summary.json) · [Circuit](flow/cross.json)

There is a second way past the marker obstruction. Demand a reusable record from which the response after **any** continuation can be read by XOR and constants, as in the [previous pullback theorem](../discovery-demand/PULLBACK.md). Under the stay law even one nonconstant observable forces full rank 231 including one. Hence at least 230 stored bits are necessary in this model. Store the 230 nonroot indicators, with zero for the root. A valid state is required. The reset costs no decoding. Entering from arbitrary valid ten-bit pins instead costs 220 products for a complete linear readout basis by that theorem, plus linear conversion.

## A general exact price

On any finite rooted prefix tree with rejection staying put, let P,C indicate the two endpoints of an edge from parent to child. Let A indicate the corresponding offer, B the pop request. They are one-hot within each pair or both zero. In binary arithmetic

    (P + B)(C + A) = PA + CB.

The terms PC and BA vanish. The right side is the pulse for crossing this edge in **either** direction. Toggle the endpoints by the pulse. In parallel do this for every edge. At most one pulse is active, including at a branching parent. A silent marker is an ordinary tree edge even though both endpoints have the same grade. Any current or next observable, including the sign and the entire vector of 47 responses, is a linear readout. This uses no role order or cut selection. It applies to any renaming of the tree.

Let n be the number of states. Even granting arbitrary free functions of state alone and of request alone, **n−1 products are necessary and sufficient** for the linear next record with a pop action and an idle request. Each pulse is recoverable as the difference of the old and new indicators for its child's entire subtree. A linear combination of the pulses that is a sum of a state-only and request-only function must have constant difference between pop and idle, independent of state. That difference is zero at the root. At each child it equals that child's edge coefficient. Hence every coefficient is zero. Each product adds at most one dimension, even in a cascade. [Lean](Flow.lean) checks the local identity and this coefficient argument on the pop/idle restriction.

If the output also reports a successful pop, one more dimension is necessary whenever some offer is allowed at some states and denied at others. Pop versus idle would force every edge coefficient equal to the coefficient of that output. If all were one, the difference for that offer versus idle would be its nonconstant permission. A single additional product of pop and nonroot status suffices. The five committed letters and success are sums of pulses. This is an exact optimal interaction count with that interface.

## No free dispatch

The [compiler](flow.py) starts from three request bits, including two idle codes, as in [the raw dispatcher](ROUTE.md). A complete decoder has exact price 8−4=4 products by affine dimension and the recursive indicator construction. The combined price is **235**. This is optimal for a circuit required to make the decoder available separately as well, because its four nonlinear request directions are independent of the 231 mixed directions. For unrestricted fusion without that intermediate requirement the general rank argument gives 231. A degree check improves the lower bound to 232.

Indeed the coefficient of the cubic request monomial on a state row is its parity over all eight commands. For an edge it is precisely the incidence column on its two endpoints. The n−1 tree columns are independent by leaf removal. They remain independent modulo constants for odd n since they have even weight. Thus 230 required directions survive modulo all terms of degree at most three in the joint state and request inputs. The first two paid gates have degree at most three, so at least 232 are necessary. This projection can also be evaluated directly by subtracting the root row before parity. Full-rank state representations are related on valid states by affine decoding so the argument is independent of basis.

| Same 230-bit state and three-bit request | Products | XORs | Depth |
|---|---:|---:|---:|
| Independent push and inverse | 465 | 4,799 | 28 |
| One edge pulse | 235 | 4,986 | 28 |

All 294 outputs agree with the atlas on all 231 × 8 inputs, including the old 47 replies, success, next ten pins, committed letter, pop status and 230 next indicator bits. All-zero initial state and closure on valid states imply correctness on all streams. The 230 extra products in the first row buy no new information needed for the update. The construction pays 187 additional XORs. The [compact circuit](ROUTE.md) is preferable if storage or XORs dominate. No CPU timing is inferred.

## Replay

With the same pinned exports as [history](HISTORY.md), from this directory

```bash
lean Flow.lean | diff -u Flow.log -
tmp=$(mktemp -d)
OUT="$tmp" python3 -B flow.py
diff -r flow "$tmp"
```

Lean 4.15.0 and Python 3.12.14 exited 0. Propext only on the two Boolean lemmas, no axioms on the coefficient lemma. The tree rank and degree proofs above are mathematical with independent finite binary rank checks.

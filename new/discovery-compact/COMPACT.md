# Crossed products on the original ten bits

[Circuit](compact/net.json) · [Price and pairings](compact/bill.json) · [Compiler](compact.py) · [Native overlap check](compact/Share.obl) · [Prior wide theorem](../discovery-marker/FLOW.md) · [Input and output contract](../discovery-marker/ROUTE.md)

The 230 persistent indicators can be removed. Keep the [208-product static net](../discovery-marker/TENSOR.md) for all 47 answers. It already makes available, by linear readout, the state functions needed to route the next ten pins. Use the three raw request bits. No new stored bit is used.

## One exclusion suffices if the overlap is recoverable

Let u,v be disjoint request pulses. The state predicates p,q need not exclude each other.

    pu + qv = (p+v)(q+u) + pq

Addition is other and multiplication is change. Pairing saves a product if pq lies in the available state span. This is the exact condition for this correction to be linear. If it fails, parity elimination supplies a cancelling subset of keys on which the missing column is odd. The [native fixture](compact/Share.obl) checks the identity including simultaneous positive state predicates, refutes omission of the overlap for the general case and checks repair.

For each output bit, take the difference between a committed transition and staying put. For each request this is a binary column on the 1,024 keys, zero on denied and unused keys. There are six history outputs, five committed letter pulses and one successful-pop pulse. Success and next grade follow by linear readout. These columns come directly from the transition contract. None of the 230 individual edges is a persistent wire. Raw requests 6 and 7 are idle.

All 35 nonzero history differences, ten directional letter predicates and the pop predicate are available by XOR on the existing static net. Test every possible pair in each output by eliminating its overlap. The exact recurrence either spends one product on a single remaining column or pairs it with any admissible partner for one. Minimize count and use correction length and index order only to represent ties. Every history output needs three products in this family. The five letter pulses cost 2,1,1,2,1 and successful pop costs one.

| Same ten inputs and three request bits | Static | Decoder | Route after decoding | Total products | XOR | Depth |
|---|---:|---:|---:|---:|---:|---:|
| Previous | 208 | 4 | 45 | 257 | 1152 | 34 |
| Overlap repair | 208 | 4 | 26 | **238** | 1347 | 36 |

For comparison the wide circuit uses 235 products, 4986 XORs and 230 stored bits. This version trades 195 additional XORs versus the prior compact circuit. Gate count is separate from latency.

## A general lower bound for a single routing layer

Grant every state-only and request-only function. For each target remove its idle column and subtract its value at a fixed state from every state column. Stack all resulting state vectors, for all outputs and commands. A single product of two sums of state-only and request-only functions contributes at most two directions to this space. Pure terms vanish. XOR cannot increase the dimension beyond the union of the contributing directions. The same bound holds for overall outputs sharing these products. The measured rank is 45, unchanged modulo constants, so at least 23 products are necessary for any such layer. Cascades involving mixed signals are outside that bound. The value 26 is the minimum of the specified coordinate-by-coordinate matching problem.

## Reproduce

With the [pinned native build and exports](../discovery-self/REUSE.md#native-replay) and CPython 3.12.14

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B compact.py
diff -r compact "$tmp"
```

Exit 0. Re-evaluated the entire static circuit and all 64 complete output bits for all 8,192 inputs against the original atlas and answer bank. This includes 48 directed silent marker steps, 1,388 live denials and 6,344 requests at unused keys. The tensor construction and code choices were inherited here. This is a conditional synthesis result.

# Exact charge for learning what a purchase achieved

[Lean theorem](Probes.lean) · [Native test](probes/Probe.obl) · [Full counts](probes/probe.json) · [Reproducer](probes.py) · [State theorem](FUTURES.md)

This is a separate discovery problem with an explicit interface. Hold a known space A of free readings. A hidden action has appended one product, possibly redundant. Ask only **is t now free?** for any t, with unit charge per answer. The questions may be adaptive. This is the zero-further-change Build judgment. It is stricter than ordinary coverage by the raw keys. No access to the hidden wire, its operands or an encoded label is assumed. This charge is not a lower bound on direct discovery from the visible bank.

Let D be the set of attainable nonzero cosets modulo A. Model the unchanged state as ∅ and each other state by its single new direction i in D. In the binary field there is just one nonzero scalar. Therefore a free-answer question is always true for t in A, always false for an unattainable nonzero coset, and otherwise tests exactly one state i. Conversely any i can be probed by any of its representatives.

## Sharp necessary and sufficient set

For **any** requested result F on these cases, the unique minimum set of informative probe classes is

    S(F) = { i in D | F(i) differs from F(∅) }.

Indeed, the only possible distinction between i and ∅ is the test for i itself. Omitting it violates D4. Asking all tests in S(F) suffices because a positive answer identifies i and the all-negative record has the common default result. [Lean](Probes.lean) verifies both directions for arbitrary index and answer types. Even an adaptive procedure must ask every one on the unchanged transcript. This gives the same exact worst-case charge. If no unchanged action is allowed, this proof no longer applies as stated.

For Boolean F there is an explicit D7 expression on those judgments. XOR the required indicators and add the default bit. They are disjoint. With default zero and s>0 necessary indicators, exactly s−1 binary nodes suffice after acquisition and are necessary by fan-in two. A connected output cone with g binary nodes has at most g+1 distinct input leaves. The constant-zero case requires a supplied zero or construction of zero. External membership tests remain external judgments. The language of required features here follows from the declared questions, with no profile scoring.

## Blueprint 25

The [previous quotient computation](FUTURES.md) and independent regeneration give 172,322 states including no change.

| Required F | Exact worst-case membership probes |
|---|---:|
| Name the acquired state | 172,321 |
| Detect whether any new state was acquired | 172,321 |
| Return the vector of all 47 named free-answer statuses | 1 |
| Mere semantic recoverability on live keys | 0 |

Only a1 changes its availability among named answers. The other 172,321 states all give the original 47-bit status vector. Arbitrary binary questions with an externally supplied codebook could instead distinguish the whole state in 18 bits. Charging for making those features from membership tests restores the probe lower bound. Extending the interface is consequential.

The full experiment regenerated all directions and evaluated each status vector. On an eleven-state sample the original Swift repair engine verified all minimum sizes 0 through 10, each unique as a subset. Native other and change build the test and certify disjointness of a sample pair. Native force exhibits the unresolved fibre when one probe is absent, covers refutes the omission and derive computes the last combination. Swift did not run a 172,321-column search.

## Replay

Use the [pinned exports](BOUNDARY.md#replay) and run from this directory.

```bash
lean Probes.lean | diff -u Probes.log -
out=$(mktemp -d)
OUT="$out" python3 -B probes.py
diff -r probes "$out"
```

Lean 4.15.0, CPython 3.12.14, exit 0, no sorry. Propext, Classical.choice and Quot.sound are reported. This supplementary experiment took 1.087 s wall in the first process measurement, separate from the original replication. It is unnecessary for the one-deployment path.

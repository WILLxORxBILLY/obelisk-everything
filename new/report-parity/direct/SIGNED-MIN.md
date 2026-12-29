# Minimum sizes when the original sign survives

A reading retains sign if two legal trees with the same reading have the same source bit `rd`. This is a property of the information available in the reading. It requires no choice of a bit coordinate in the state space.

Write $P(x,y)$ for $x*y=x*(x*(y*x))$ and $P(y,x)$ for the reverse comparison. Count distinct readings **reached by legal trees**. No carrying, finiteness, generation of the entire carrier or symmetry is assumed.

| Given sign retention | Minimum reached | Lean lower bound |
|---|---:|---|
| At least one comparison fails | 8 | `SignedMin.eight` |
| Both fail | 10 | `SignedMin.ten` |
| At least one fails and either maker is recoverable given the other | 12 | `SignedMin.twelve` |

## Why these counts

Each signed label is a meaning and a source bit. All six labels occur already on the seeds, $x*y$, $y*x$, $(x*y)*y$ and $x*(x*y)$. Distinct labels force distinct readings.

A failed comparison separates both its answers and the second inputs to its outer operation. The paired trees in each cell have the same label.

| Failure | Distinct second inputs | Distinct answers |
|---|---|---|
| $P(x,y)$ | $y$ and $x*(y*x)$ at $Y_0$ | $x*y$ and $x*(x*(y*x))$ at $Z_0$ |
| $P(y,x)$ | $x$ and $y*(x*y)$ at $X_0$ | $y*x$ and $y*(y*(x*y))$ at $Z_1$ |

Each split adds at least one reading to its own label. The four labels are different.

Suppose the second maker is recoverable given the first and the answer. Take any family of distinct readings at one label. To transfer them to a different meaning, multiply on the left by a fixed legal tree of the third meaning. Choose its bit so that the source sign formula gives the desired output bit. Recovery keeps all outputs distinct. To change only the bit, go through another meaning. With first-maker recovery, multiply on the right instead.

This argument works for any family size. With sign retention, the six resulting families are disjoint. In particular **any** extra distinction within one signed label forces at least twelve readings. For a finite reached set, mutual injections between signed fibres imply equal sizes, so the total is a multiple of six. This last counting consequence follows by hand from the Lean transfer theorem.

## Attainment and verification

[SignedMin.lean](SignedMin.lean) proves the lower bounds by producing legal trees with pairwise distinct outputs. The types of indices are six labels plus the two values of one bit (eight indices), six labels plus four bit pairs (ten), and two copies of the six labels (twelve). More generally, `transfer` and `sixfold` work for arbitrary index types. The [axiom report](logs/SignedMin.log) comes from Lean 4.15.0 with warnings treated as errors.

The upper bounds are witnessed independently in [extrema.py](extrema.py). Its `marked_sign` retains the sign and marks selected seed leaves. A product is marked exactly when its output meaning is $Z$, the first input bit is zero and the second input is marked. Selecting $y$ alone makes just $P(x,y)$ fail at eight readings. Selecting $x$ alone reverses the outcome. Selecting both gives ten. The `twelve` table recovers both makers and realizes all four outcomes depending on the chosen seeds. These finite checks supply examples separately from the Lean lower bounds.

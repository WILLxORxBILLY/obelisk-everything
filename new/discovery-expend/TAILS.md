# Complete turn distribution frontier with arbitrary reading budgets

[Full signed enumeration](tails.cpp) · [All final vectors and intermediate projections](evidence/tails.log) · [Independent scalar calculation](RAW.md)

Let n_j count states requiring the jth turn. A distribution dominates another when every n_j is no larger. This is first-order stochastic dominance of movement under the uniform prior. Earlier stopping can matter even where the mean price has only one optimum.

**There are precisely four undominated turn distributions for deterministic adaptive policies, with no deadline.** The first four entries are always 4,320, 4,320, 2,080, 1,152 on this frontier. All entries after the eighth vanish.

| Plan | Fifth | Sixth | Seventh | Eighth | Total turns | Maximum |
|---|---:|---:|---:|---:|---:|---:|
| A | 640 | 224 | 0 | 0 | 12,736 | 6 |
| B | 576 | 288 | 0 | 0 | 12,736 | 6 |
| C | 576 | 256 | 128 | 0 | 12,832 | 7 |
| D | 576 | 256 | 64 | 32 | 12,800 | 8 |

For an arbitrary nondecreasing movement loss g, multiply column j by g(j) minus g(j−1), sum, divide by 4,320 and add g(0). Include the common first four columns. The minimum over the four rows is exact. For mixtures of policies take the lower boundary of their convex hull. In particular C and D also win under some monotone losses, since a large penalty at the fifth and sixth turns favors them, and the seventh and eighth penalties can order them either way.

## Completeness certificate

For every current ordered response tuple, keep the exact set of survivors among all 4,320 states. A singleton may stop. Each larger class must move. For that class add its size at the current turn and take the union of future vector families across actors. Across independently steerable answer classes take all pairwise sums. Discard coordinatewise dominated vectors after each operation. Union and translation preserve dominance, so every discarded completion has a kept alternative at least as good in every coordinate. The zero vector permits immediate termination of an actor loop. This enumeration makes no sign-independence assumption.

At the end of the projected horizon ignore all subsequent charges. At eight the minimum vectors can still include paths unfinished after the eighth move. At **nine** every minimum vector has last coordinate zero. Every witness therefore actually finishes by turn eight, with reads at that stop if needed. Any longer policy projects to a vector weakly dominated by one of these four. Since the dominating witness has no uncounted tail, it dominates on the whole infinite sequence. This proves both attainability and exclusion without imposing an eight-turn limit. The computation uses 7,138,074 distinct cached entries across four horizons.

The [scalar result](HORIZON.md) and this distributional result have different objectives. At mean equality only A and B are possible. An equal-mean vector cannot be strictly dominated. There are **no intermediate deterministic values** between 576 and 640 for n₅ at the optimum. Policy mixtures interpolate those two. The movement calculation allows unlimited readings.

# 16.5 · Exactly which readings are needed at each integer mass?

[Common aperture](aperture/README.md) · [Code](lattice.py) · [All 1,024 certificates](lattice.json) · [Run](lattice.log) · [Earlier five-tick test](../lift/STAR.md)

## I. The exact fixed-subset problem

Use the **four** ticks of PairFold-6-v1. Readings in chronological order are $(1,0),(1,1),(1,2),(2,0),(2,1),(3,0),(3,1),(3,2),(4,0),(4,1)$. We number these slots 1 to 10 in prose, and 0 to 9 inside arrays. Columns are zero-based. Supply both initial margins of a nonnegative integer triangular population of total $Q$. Choose a subset before seeing the margins or measurements. Require uniqueness for every such table. This is a different quantifier from choosing after seeing the margins, and from authenticating a specified acquisition history.

**The exact optimum** follows. For $Q=0$ the table is zero.

| $Q$ | Fewest fixed readings | Number of optimal subsets | One optimum, numbered from 1 |
|---:|---:|---:|---|
| 1 | 0 | 1 | none |
| 2 | 2 | 1 | 8, 10 |
| 3 | 3 | 2 | 6, 8, 10 |
| 4–6 | 4 | 1 | 7–10 |
| 7 | 5 | 1 | 3, 7–10 |
| 8 | 6 | 2 | 1, 3, 7–10 |
| 9 | 7 | 1 | 3, 5–10 |
| 10 | 8 | 2 | 1–3, 5, 7–10 |
| 11–12 | 8 | 1 | 2–3, 5–10 |
| 13–18 | 9 | 1 | 2–10 |
| 19 and above | 10 | 1 | all |

The physical units for general $Q>0$ divide raw tick-$t$ scalars by $Q4^t$. The fixed native rails here are tested at $Q=2$. Increasing the range costs precision and possibly multiple protected transfers. No higher-mass native implementation is assumed.

## II. Proof by reduction to an integer minimum

Let $A$ be the 21-row integer matrix from the eleven independent initial margins and the ten selected measurements, computed by propagating each elementary cell. Its determinant is $-12$ in the stated order. For a retained set $J$ define
$$
 \mu(J)=\min_{v\ne0}\frac{\|v\|_1}{2}
$$
over integer differences with zero margins and all retained measurements zero. The empty minimum is infinite. A collision implies $\mu(J)\le Q$. Conversely positive and negative parts of any minimizer give two nonnegative populations with the same margins and retained observations. Pad both at one common cell to reach any greater mass. Thus uniqueness is exactly $Q<\mu(J)$. This is also the sharp ambiguity threshold if only an upper bound on $Q$ is given.

Clear denominators of the last ten inverse columns to get primitive integer moves. The single-slot gaps are $1,1,1,1,1,1,1,3,1,4$. Their half norms are
$$19,10,7,13,9,11,4,2,4,2.$$
An omitted slot gives an immediate upper bound. Missing either slot 8 or slot 10 settles the minimum at two, since one atom is determined by its margins. This short circuit handles **all** nonintegral inverse columns. For the remaining masks, integer linear combinations of omitted inverse columns give exactly the lattice. Indeed the coefficients are the undisclosed integer measurement differences themselves.

Let $b$ be the smallest single-slot upper bound. To seek an improvement it suffices to search squared Euclidean length at most $(b-1)^2$. If a difference has half norm $a$, each positive cell requires its amount in negative entries both in the same row and in the same column, on disjoint supports. Each negative cell has the symmetric bound. Thus $\|v\|_\infty\le a/2$ and $\|v\|_2^2\le a^2$. The checker forms the orthogonalized basis by exact rational Gram–Schmidt. For each unfixed integral coefficient $z_i$, after fixing all later coefficients, the squared length contribution is
$$\|b_i^*\|^2\left(z_i+\sum_{j>i}z_j\alpha_{ji}\right)^2,$$
where $\alpha_{ji}$ are the multipliers against earlier orthogonal vectors. Enumerate from the floor of the negative shift out to one plus the integer square root of the remaining budget divided by $\|b_i^*\|^2$. Reject overspend using exact fractions. This includes every candidate inside the ball. There are 17,009 recursive visits over all masks. The data retain the minimum, a realizing integer move and its visible differences for every non-full mask. This is a finite exact proof by enumeration, with no polynomial lattice algorithm claimed for growing dimensions.

## III. The history and the selected witness

For $Q=2$ the 231 populations give 196 margin classes. Of these, 161 are singletons and 35 have exactly two tables, by enumerating unordered pairs of the 21 cells with repetition. Equivalently the two multisets of endpoints admit at most two matchings. Every ambiguous pair differs at slot 8 or 10. The positive squares 34 and 24 differ solely at slot 8 and solely at slot 10, respectively. This forces exactly this fixed pair. With margins available **before issuing**, form both possible matchings, remove inadmissible cells, propagate the candidates and take the earlier distinguishing slot. This is a deterministic schedule using at most one scalar, necessary in the worst case. It does not use the hidden table. The emitter of the fixed three-site program audits the prescribed full ten readings. The one-reading scheduling theorem assumes permission to open the selected slot. Recovering a table from a subset cannot certify that the other required acquisitions happened.

For a literal test use the measured positive aligned square 24 with its original margins. [All ten](held-full.gz) give 35,973 clauses and 2,170,700 bits. [Just 8 and 10](held-two.gz) give 20,434 clauses and 1,152,899 bits. Each has one model. [Only 8](held-one.gz) gives 12,428 clauses and 649,523 bits with exactly two different population prefixes. The encoder reuses the [forward columns and binary adder clauses](../lift/BRIDGE.md), with 252 distinguished cell bits and no pins on a recovered solution. All complete models appear in [the data](lattice.json). The program parses the serialized formulas and checks both original tables and reversals of auxiliary bits. The one-slot query is outside the exclusive promise. No correctness of a failed restriction is used.

# 209 · The exact fractional order of the sixteen-site family

[Dual being tested](../../matrix30/blocks/README.md) · [New redistribution](../flow/README.md) · [Ledger](orbits.csv) · [Exact algebra](check.py) · [Independent audit](audit.py)

Take D with a common **squared** radius $a\ge1$, arbitrary probabilities, and no eigenvalue splitting. We calculate the least order k at which the best Report 207 certificate proves the sign $c\ge47/50$. This is a theorem about the test, including optimization over the entire allowed determinant floor. It does not assume that the true optimum changes at those thresholds.

| From (included) | Until (excluded) | k | Polynomial vanishing at left endpoint if irrational |
|---|---|---:|---|
| 1 | $a_{11}$ | 12 | |
| $a_{11}=1.11542622\ldots$ | $a_{10}$ | 11 | $194a^2-575a+400$ |
| $a_{10}=1.35915577\ldots$ | $16/11$ | 10 | $117a^3+471a^2-3505a+3600$ |
| $16/11$ | $a_7$ | 8 | |
| $a_7=1.91231943\ldots$ | $5/2$ | 7 | $420a^2-343a-880$ |
| $5/2$ | infinity | 1 | |

Decimal prefixes are isolators with the next unit in the last place as upper endpoint. In particular **nine is skipped**. Any inward displacement from D however small requires at least seven. Exact value at every contraction requires sixteen by connectedness in 207.

## Proof

Number sites by even five-bit words V in increasing order. Join Hamming distance two, with adjacency matrix A. The other distinct pairs have distance four. The Clifford product satisfies the quadratic with root mean $h=1+a\cos$ and root product $(a-1)^2$, each pair of roots counted twice, by multiplying the factors with their Clifford conjugates. Thus with $\lambda=7/50$, the excess over $\lambda(a-1)^2$ is $[h^2-(a-1)^2]_+$, giving
$$
 F=(4a-v)I+(u-v)A+vJ,\quad
 u=\tfrac{24}{25}a(5/2-a)_+,\qquad v=\tfrac{16}{25}a(5/4-a)_+.
$$
Here J is all ones. We have $A^2=4I+6J$, $A\mathbf1=10\mathbf1$, and $0\le t=(u-v)/(4a-v)\le1/3$. Thus F is positive definite. Uniform weights uniquely minimize, giving $\lambda(a-1)^2+(4a+10u+5v)/16$. On the two contraction intervals this is concave, with values strictly above target at 1 and $5/4$, equal at $5/2$. It increases thereafter.

Write $m_B=\min\{p^\top(I+t A_B)p:p\ge0,\ \sum p_i=1\}$. The best lower bound of 207 is
$$
 \lambda(a-1)^2+\max_{|B|\le k}\frac{|B|}{16}\{v+(4a-v)m_B\}.
$$
Indeed with floor $\gamma\le\lambda$ and scalar dual variable z the local cost is
$(1-z\sqrt\gamma(a-1))_+^2/[(\lambda-\gamma)(a-1)^2+v+(4a-v)m_B]$.
Membership mass totals 16 counting set sizes. Minimize cost per membership and achieve this ratio by translating a best set by all even words, counting multiplicities and dividing by its size. Minimizing the resulting scalar quadratic and taking the reciprocal gives the displayed expression at full floor. The contribution from $\gamma$ for any fixed panel has slope $(1-|B|/16)(a-1)^2\ge0$.

## Exact sign decisions

Use the following panels to win down to the claimed thresholds. On the displayed ranges solve $(I+tA_B)z=\mathbf1$ on retained coordinates and put zero elsewhere. Then $m_B=1/\sum z_i$ if $z\ge0$ and the discarded equations have left side at least one, by completing the square on the simplex.

| Size | Panel | Dropped | Required range |
|---:|---|---|---|
| 7 | first 7 of V | none | $0\le t\le1/3$ |
| 8 | first 8 | none | same |
| 10 | 0 3 5 6 9 10 12 17 18 20 | 0 | $.27\le t\le1/3$ |
| 11 | previous plus 24 | 0 | $.25\le t\le1/3$ |
| 12 | first 12 | none | $0\le t\le1/3$ |

The exact checker verifies those inequalities and divides each price gap by its signed cut polynomial and any endpoint zero, then checks the remaining rational functions by polynomial root counts over rational intervals. On $[11/8,16/11]$ it suffices for size ten to solve all equations without positivity, a lower bound. On the smaller radii below their respective thresholds the named panels of sizes seven, eight, ten and eleven lose by the very same formulas, with the retained coordinates optimal.

Every **other** set through size eleven loses wherever its size must fail. Translate to include zero and apply all 120 coordinate permutations with all possible anchors. There are 135 representatives in total. For each non-designated representative the ledger gives one positive integer vector. Normalize by its sum and use it as a trial point for the minimum. These trials give upper bounds, so strict loss rules out even the optimized panel. Only six vectors are nonuniform. Check the two quadratic pieces up to the following rational endpoints, slightly beyond the respective cuts except at D itself.

| Size | Upper limit |
|---|---|
| 1–6 | $5/2$ excluded |
| 7 | 1.913 |
| 8–9 | 1.455 |
| 10 | 1.36 |
| 11 | 1.116 |

The independent Fraction audit expands the full orbits, checks disjointness and all 63,018 unrooted panels through size eleven and tests each trial quadratic at its endpoints and interior maximum if present. It requires no symbolic algebra. The named stationary panels use the symbolic checker above. All panels, sizes and rational ranges are explicit. This is an exhaustive finite decision on the continuum of radii with the stated symmetry, without a radius grid.

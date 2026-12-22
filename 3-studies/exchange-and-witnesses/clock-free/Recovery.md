# What a failed identification tells us

Start with a finite table. A row is a possible preparation. A column is a test. Each test partitions the rows according to which of them it can distinguish. Rename every column, its outcomes and the rows. The same permutation of the rows must be used throughout. No graph, positions or successor are supplied.

A set of tests **identifies** the rows when no two rows agree on all the selected tests. This is an injectivity question. To return an external name for the surviving row, one also needs a dictionary. Here we can even discard the entire table and retain one yes-or-no identification answer for each subset. The following arguments require no noise model, state coordinates, transition law or probabilities.

## The Three Erasures Theorem

Suppose the failed erasures are exactly the subsets containing at least two edges of some simple cycle on the tests. There may be extra tests in an erasure. The two edges may touch. Then the failures for **erasures of size three alone** recover that cycle uniquely, for length at least five.

**Proof.** A triple fails exactly when it is a run of three neighboring vertices. Count the failed triples containing a given pair. A neighbor pair occurs twice, a distance-two pair once and all other pairs zero times. Join pairs with count two. This construction commutes with every renaming. It uses no ordering of the triples or their members. It also gives a way to test the hypothesis. Check that the reconstructed graph is a single cycle and that the observed failure rule agrees with the edge condition on the subsets claimed. Agreement on triples alone does not certify larger erasures. In [the experiment](orbit.py) the check on all subsets uses the disagreement sets of all 528 row pairs.

For 33 tests, 33 of the 5,456 possible erasure triples fail. The recovered graph determines an integer distance and which tests are between others on the shorter arc. It has 33 possible origins and two directions. The entire identification rule has exactly these 66 symmetries, since it is defined by the edges and conversely determines them.

## The Unique Minimum Table Theorem

For any cycle length $n\ge16$, among **all finite tables with arbitrary outcome sets** realizing this complete pattern of failures, the minimum number of rows is $n$. Every minimum table is the same up to renaming of rows and used outcomes. Make one row for each edge. At each test give its two incident edges separate singleton outcomes and put all other rows together. This describes every minimum table, even if nobody was given the cycle.

**Proof of existence.** The tests distinguishing two edge-rows are precisely the vertices in their union. An erasure hides that pair exactly when it contains both edges. Thus the proposed table works.

**Proof of necessity and uniqueness.** For any two rows their disagreement set consists of the tests on which they differ. An erasure fails exactly when it contains such a set. Every inclusion-minimal failed erasure must therefore equal a disagreement set. Select one witnessing row pair for each minimal failure. A row pair can be selected only once.

Index the edges cyclically for this proof. The minimal failures are the unions of two different edges, except pairs of edges at index distance two. Those unions contain a smaller failing triple. The remaining unions are distinct and minimal. They consist of neighboring edges (three vertices) or two edges separated enough to have no other induced edge. Consequently there are $n(n-3)/2$ selected pairs. Each edge has $n-3$ allowed partners. Each vertex occurs in $2(n-3)-1$ selected sets, subtracting the pair formed by its two incident edges. A union containing both ends of an edge must use that edge. The sole alternative would use the two flanking edges at forbidden index distance two.

Let the table have $m\le n$ rows. Counting pairs gives $m\ge n-1$, and there are at most $n$ unselected pairs. At each test at most $3n-7$ row pairs differ. Hence one outcome contains all but at most three rows. Otherwise, even the most concentrated partition with each block of size at most $m-4$ separates at least $4(m-4)\ge4(n-5)>3n-7$ pairs. Concentration minimizes separated pairs because transferring an element from a smaller group to a larger one increases the number of agreements. Write $T_i$ for the at most three rows outside this unique largest block at test $i$.

Fix neighboring tests $i,j$, and let $r=|T_i\cap T_j|$. There are $n-3$ selected pairs disagreeing at both. Suppose **every** common minority row also belongs to some third $T_k$, possibly different for each such row. For that row, a partner either belongs to $T_k$ (at most two others), or differs from it also at $k$. Only two selected sets at most can contain $i,j,k$, since the first edge must be $ij$ and the second must touch $k$. Thus at most four selected partners per common minority row contribute. Without a common minority row a disagreeing pair must cross from $T_i\setminus T_j$ to $T_j\setminus T_i$. Altogether

$$
 n-3\ \le\ 4r+(3-r)^2\ \le\ 12.
$$

This contradicts $n\ge16$. Every edge therefore has a row whose minority tests are **exactly** its endpoints. The rows for distinct edges must differ, so $m=n$ and all rows are accounted for. At a vertex the two minority rows must have distinct outcomes. Merging them makes them differ at only the two outer vertices, yet every erasure of two tests must succeed. This completes uniqueness.

For 33 tests there are 495 minimal failures, 33 of size three and 462 of size four. A minimal table has exactly three outcomes at each test with multiplicities 31, 1, 1. The lower bound concerns reproducing the identification status of **every subset**. It does not say that reconstructing a graph alone requires 33 rows.

## The Sixteen Tests Theorem

For 33 tests, the smallest identifying panels contain 16 tests. There are exactly 33 such panels. They recover a **second** cycle using only panel membership. Connect two tests that occur together in 15 minimum panels. These are exactly pairs two edges apart in the first cycle.

**Proof.** A retained test covers its two incident edges. At least 32 of the 33 edges must be covered. Sixteen tests suffice precisely when they cover disjoint pairs. Choose the one uncovered edge, then the remaining chain of 32 edges has a unique pairing from its ends. The 33 solutions are thus the translates of $\{0,2,4,\ldots,30\}$ in the first cycle. In the step-two cycle these are all windows of length 16. Tests separated by shortest distance $d$ there occur together $16-d$ times. The unique maximum for distinct tests is 15.

## The Fastest Clock Theorem

Consider only samplers taking a fixed stride $s$ around the **first** cycle, one report per step, at equal report cost. The shortest consecutive identifying window is

$$
 L(s)=32-\min(u,33-u),\qquad u=s^{-1}\bmod 33
$$

for a unit stride. Nonunits never identify. The optimum is 16 and the only optimal strides are $+2,-2$.

**Proof.** Write $h=\min(u,33-u)$. In units of the stride the covered edge indices are one interval of length $L$ and its translate by $u$ (or $-u$ depending on edge convention). The translated interval adds $\min(L,h,33-L)$ sites, by counting its extension on the shorter side up to the available empty space. Equivalently its overlap has size $\max(0,L-h)+\max(0,L-(33-h))$. The first union of size at least 32 occurs at $32-h$, since $h\le16$. A nonunit visits at most 11 tests. Finally $h=16$ exactly for $s=\pm2$.

| Stride up to sign in the first cycle | 1 | 2 | 4 | 5 | 7 | 8 | 10 | 13 | 14 | 16 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Consecutive reports needed | 31 | 16 | 24 | 19 | 18 | 28 | 22 | 27 | 25 | 30 |

For any cyclic permutation of the tests, every length-16 window identifies if and only if the permutation follows the second cycle in either direction. Successive windows share 15 positions. Among the 33 panels each has just two such neighbors, the two shifts by one in the second cycle. All 33 windows of a cyclic permutation are distinct. Therefore the panels must be visited in that cyclic order or its reverse. The unique test leaving each window recovers the schedule itself, up to rotation and reflection.

The cost is reports, with a free choice of sampler. A preference for fast identification is an additional objective. All ten undirected unit strides have the same unordered test collection. The data alone do not certify which sampler ran, what it cost in seconds, or which direction is physically forward.

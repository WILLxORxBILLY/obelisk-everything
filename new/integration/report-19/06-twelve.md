# 06 · At rank six two flips separate adaptive and fixed acquisition

**Theorem 19.6.** On the full rank-six orbit with two arbitrary response flips the optimal fixed length is **13**. The adaptive length is **12** by §04. A specified candidate can be checked in **9** fixed queries by Theorem 19.4. These are three different costs for the same 32 forms.

The upper witness is the following list of triples in low-bit-first integer coordinates.

~~~text
(3,5,17)   (2,8,21)   (5,9,17)    (2,4,8)    (5,9,18)
(3,9,20)   (1,6,10)   (6,10,16)   (5,10,17)  (4,10,19)
(3,5,24)   (3,12,17)  (3,9,17)
~~~

Its 496 unordered distances have histogram $5:112,\ 6:152,\ 7:104,\ 8:64,\ 9:32,\ 10:24,\ 11:8$. The lower proof is a finite exhaustive argument over actual scalar columns, using only integer comparisons. [Python reductions and witness](fixed.py) · [Subset enumeration](fixed.cpp) · [Data](certificates/fixed.json).

## Why a length-twelve list would have to be balanced

Assume distance at least five and length twelve. Normalize columns by their response on the standard frame. Use the 155 nonconstant columns of §04, with the row order changed to put the standard frame last. A constant column is impossible by the length-eleven sphere bound. Each pair of fixed positions cuts groups of size at most twelve, and each triple groups of size at most six. To see this, after fixing two or three bits append parity to the remaining ten or nine coordinates. The respective lengths become eleven and ten with minimum distance at least six. On $m$ binary rows the sum of pair distances is at most $n m^2/4$ for length $n$, by summing over coordinates. Comparing to $6\binom m2$ gives both bounds. In particular two questions cannot be identical even up to complementation, since at least sixteen rows would agree on both.

A biased column splits 24 and 8. On its 24-set every other column splits exactly twelve and twelve, and every pair of other columns splits it into four sixes. Thus the eleven other columns restricted to this group would all be balanced, with balanced pairwise XORs. For each possible biased column form the graph of all columns satisfying the first condition, joining those with balanced XOR. Its maximum clique has size **seven** for all sixty cases. The Python function cliques checks by including each possible least remaining vertex and restricting the successors to neighbours. Branches with fewer vertices left than an incumbent cannot improve it. All columns must therefore be balanced.

If two balanced columns differ in eight or twenty-four places, they have two common pattern groups of size twelve. On each such group the parity-extended length-eleven code attains equality in the preceding bound. Thus every pair has distance six. In sign notation append a constant column. The resulting square twelve-by-twelve matrix has orthogonal rows and hence orthogonal columns. Consequently the other ten columns must be balanced on each group and have balanced pairwise XORs there. The simultaneous clique test has maximum **four** for all 720 such pairs. We may exclude them. The remaining pair distances among eligible columns are 12, 16 and 20.

## Closing the finite search

Let $J=I+\mathbf1\mathbf1^t$ in six coordinates. It sends the standard basis to its complement and adds the characteristic vector to every odd column. The change of any response under $F\mapsto JF$ is independent of $F$. Expand the cubic and use the common quadratic and linear moments of an orthonormal basis. There are sixteen complementary pairs, with no fixed frame. For example, a fixed frame would contain a column and its complement, whose sum is the characteristic vector, precluding any third orthogonal unit column. Call a balanced column odd if it changes on this involution, even otherwise. The counts are 80 and 15. At least five odd columns must occur.

All eighty odd columns lie in one orbit of orthogonal coordinate changes, up to adding a constant. The certificate supplies an ordered basis for each change. The calculation acts on rows by a single permutation and renormalizes at the last row. The transformation preserves the set of legal columns and commutes with $J$. Fix the first odd column. Enumerate all subsets including it with $\ell=5,\ldots,12$ odd members, excluding the impossible pair distances. In particular an ordered presentation cannot escape the enumeration by repetition or permutation.

The rows of the fifteen even columns give exactly sixteen distinct labels, one per complementary pair. Their differences are precisely the fifteen nonzero labels, each of weight eight, as checked before the enumeration. Each even column has weight eight on one representative per pair. Choose one representative from each pair and write $d_{ij}$ for the distance on the chosen odd columns. The two possible cross distances there are $d_{ij}$ and $\ell-d_{ij}$. Thus on label difference $u$ the chosen even columns must give at least
$$
       h_u=\max_{i,j:\,L_i+L_j=u}\max(0,5-\min(d_{ij},\ell-d_{ij}))
$$
ones. Reject immediately if any $h_u>12-\ell$ or their sum exceeds $8(12-\ell)$. For the rest, check **all** subsets of $12-\ell$ of the fifteen even columns, counted on these fifteen differences. This last test is sufficient too, since complementary partners already differ on all $\ell$ odd positions.

| Odd columns | Subsets with first fixed | Pass the two demand bounds | Admit even completion |
|---:|---:|---:|---:|
|5|83,438|830|0|
|6|247,512|792|0|
|7|400,078|70|0|
|8|381,388|166|0|
|9|237,600|0|0|
|10|106,710|0|0|
|11|37,884|0|0|
|12|11,250|0|0|

All masks fit unsigned 32-bit words, distances fit ordinary integers and the counts use 64-bit counters. The calculation requires no solver status or floating comparison. This excludes twelve, and padding excludes every smaller length.

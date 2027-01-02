# 24.2 · A sharp transversal of size sixty

The [folding proof](Gluing.md) applies to all images of its 53 templates under the installed $S_5\times S_3\times S_2$ permutations. They act on the core letters freely by permutation and on the residual letters preserving the first three as a set. [density.py](density.py) verifies the induced linear changes of grade, charge and commissioning on the actual menu. They give 54,000 distinct four-station sets. A good station has a common nonzero invariant bilinear form on its linked returns. Each of the sets must contain a bad station.

**Theorem.** Any hitting set for these 54,000 sets has size at least 60, and 60 suffice. Thus every dimension-four solution would have at least 60 bad stations among 130 tested. Equality here concerns only the hitting problem. The proof does not construct any four-dimensional solution.

Index the ten product rows by residual pairs $r$. In each row put the ten core pairs $p$. The grade is the XOR of the four letters in $p,r$. The thirty other tested grades are six blocks of five. Block $j$ has the five core letters translated by residual letter $j$, with a sixth block translated by zero. The five untested grades are the residual letters alone. Use zero-based letter numbers and block 5 for the zero translation.

Fix three residual letters $T$. Their three pair rows have thirty cells. Let $w_T$ count good cells there and $d_j$ count bad cells in block $j$.

1. **Always $w_T\le15$.** For each of the ten choices of $T$, restriction to its thirty grades gives the same 1,440 forbidden sets in local coordinates. [The exact recursion](density.py) lists all independent sets of size 15 by adding cells in increasing order, ruling out a set when it completes a forbidden four. There are 30, each with row counts a permutation of $(7,4,4)$. It explicitly excludes adding a cell while keeping every 15-subset on this list. The induction is exhaustive since each new forbidden set has a largest index. [Transcript](density.log).
2. **If any $j\notin T$ has $d_j\le1$, then $w_T\le12$.** For disjoint core pairs in distinct rows, choose one letter of each pair. The two cells together with those two letters in block $j$ are a forbidden set, checked for every choice. At most one missing letter allows a good choice in each pair. Thus good pairs in different rows must intersect. For each of the $2^{10}$ masks $x$ on one row compute $I(x)$, all pairs meeting every selected pair. Try every second mask $y\subseteq I(x)$ and fill the third with $I(x\cup y)$. The largest total is 12, attained by using all pairs through a fixed letter in each row.

Combining gives
$$20w_T\le240+15\sum_{j<5,\ j\notin T}d_j+6d_5.$$
In the light case all three deficits are at least two, which already gives 72 units of slack above 240 for the possible excess of 60. Each product row occurs three times, each regular block occurs outside four triples, and the last outside ten. Thus for $P$ good product cells
$$60P\le2400+60\sum_{j=0}^5d_j.$$
Adding the good cells in the six blocks gives at most 70. In the reverse direction take all thirty block grades and the forty product cells through one fixed core letter. The verifier checks that these 70 contain no entire forbidden four. Their complement has size 60 and hits every constraint.

This counting law gives a conditional operational statement without a prior on controllers. For example, if one explicitly chooses a uniform tested station, its probability of being bad is at least $6/13$. The result is deterministic without that additional choice. Testing the four stations of any single template guarantees a bad one on the stated promise.

## Rigidity at equality

There are **exactly five** minimum covers, permuted by the five core letters. Indeed equality requires equality in every displayed local inequality. The light case has strict slack. In the other case every deficit appearing on its right must vanish. Every block occurs, so all thirty outside cells are good. Each set of three rows then attains twelve. Exhaustion of the two masks in step 2 finds exactly five maximizing ordered triples of masks. They repeat one mask three times, with possible mask 15, 113, 402, 676 or 840 in lexicographic pair order, precisely the five stars. Rows sharing a residual letter occur together in some triple, and this row adjacency graph is connected. Hence the same distinguished core letter works everywhere. Conversely every such star is obtained from the verified example by a core permutation. The [laboratory](Lab.html) switches between all five.

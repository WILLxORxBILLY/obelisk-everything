# 181 · The exact price of a collision in a population certificate

[Within-label J of 177](../sectors/README.md) · [Positive comparison 179](README.md) · [All minimizers needed for replay](solve.py) · [Independent costs](check.py) · [D and native sign loss](../../resolve26/charged/README.md)

## 1. A deliberately strengthened opponent

Allow k labels, arbitrary stochastic encoding of each shape, and **even give the verifier the exact product price on every different-label interaction**. On coincident labels it uses the within-label J contraction of 177. Assume independent randomness on the two draws given each shape. The price lost in this estimate is exactly
$$
 R=\sum_{i,j}p_i p_j(C_{ij}-J_{ij})\langle r_i,r_j\rangle
$$
for a finite iid law of masses p and stochastic rows r, with i,j now indexing the atoms. Thus a zero-loss assignment is a proper coloring of the graph of positive deficits, provided all self deficits vanish. They do vanish for Hermitian shapes. Randomization cannot improve even the *amount* of loss. Round each row independently according to its probabilities. The expected deterministic loss remains R since the diagonal deficits are zero. This is a weighted minimum uncut cost or, equivalently, maximum k-cut. Reusing a stochastic choice correlated between draws would change the question. This obstruction applies to J on the diagonal and does not rule out estimators retaining additional joint moments or the maximum in 179.

## 2. Exact curve on the optimizer candidate

Take D, the uniform 16 signs of product one on one star at $a=5/2$. For two different rows the cosine is $m=1/5$ or $-3/5$. In both cases $C=.315$, while
$$
 J=.86[2(1+am)^2-(a-1)^2]-.72(a+m)^2.
$$
Hence the losses are $g=2268/625=3.6288$ and $g+h=2762/625=4.4192$. Call the second type an edge. These are Hamming-distance-four pairs, the folded five-cube (Clebsch graph). The self cost is $10.315$.

Let $b=\lfloor16/k\rfloor,\ r=16-kb,\ M=(k-r)\binom b2+r\binom{b+1}2$. Then
$$
 \boxed{\min R=(gM+hE_k)/128,\quad
 E_1=40,\ E_2=8,\ E_3=3,\ E_k=0\ (k\ge4).}
$$
Indeed the minimum same-label pair count is M by balancing cardinalities. For two labels the least number of monochromatic edges is eight. The five Hamming-four flips are the five generators of the even subgroup with their sum zero and no other relation. The nonconstant character eigenvalues of adjacency are 1 and $-3$ by summing the corresponding signs. Thus a binary coloring cuts at most $(5+3)16/4=32$ of 40 edges. A single sign coordinate attains this with equal sizes.

For three labels any unbalanced sizes cost at least one extra g, more than $3h$. Consider sizes 6,5,5. Every independent five-set is the open neighborhood of one vertex. Translate a member to zero. The others are four pairwise intersecting two-subsets of five coordinates, necessarily a star. It follows that every six-set contains at least two edges. A set with only one would contain an independent five after deleting one endpoint. Every outside vertex of a neighborhood has two neighbors in it or is its center with five, by summing pairs of distinct generators. Thus fewer than three total edges would require two disjoint independent five-sets. Their centers must be adjacent since nonadjacent centers have two common neighbors. The remaining six vertices span three edges. For instance translate one center to zero and take the other to be generator 1. The remaining vertices are the six sums of two among generators 2 through 5, adjacent exactly on complementary pairs. This proves the bound.

For attainment, order rows lexicographically with plus before minus, reading the fifth sign from parity. Each integer encodes a subset by its set bits starting at zero. These partitions attain all remaining lower bounds through seven.
~~~
3   189 11010 54336
4   5633 10498 16532 32872
5   5633 10242 16644 32904 112
6   5121 10242 16644 33288 144 96
7   5121 10242 16388 32776 272 544 192
~~~
For eight use pairs differing in the last two signs. Split pairs into singletons successively to reach sixteen. [Solver](solve.py) includes a separate integer search through three and supplies explicit larger partitions. The formula deals with all stochastic kernels, not just the search list.

## 3. False saving on an actual nonuniform population

At fifteen the exact unavoidable loss on D is $567/20000=.02835$. Change the first two weights to $9/128,7/128$ respectively and keep the rest at $8/128$. Its **actual** independent price is $.315+10\sum p_i^2=.94+20/128^2$. Yet every encoding with at most fifteen labels loses at least $2g(7/128)^2>20/128^2$. Thus even with perfect off-diagonal information this method returns a number below W. This example is a counterexample to sufficiency of the certificate and an explicit failure of accounting, not a competitor below W. At sixteen the exact estimate is possible. For W itself the analogous zero-loss number is five, since opposite signs share a plane exactly and any two distinct axes have positive deficit.

This is a real resource threshold for **this readout**. A fixed-length label needs four bits for D. It does not authenticate which of two original sensitive grades produced a given row. Nor does it contradict [176](../redraw/README.md), where the question concerns an initial linear statistic predicting a future equality decision under redraw. The D graph and weights above are supplied geometric data. The 32 sign rows and their twofold lifts are constructed independently by the charged program in 175.

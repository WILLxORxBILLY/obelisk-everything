# When interchangeability alone forces the quaternionic table

Take the [fifteen edge labels](../six/Incidence.lean). Assume the minimum reading with recovery and opposite orders distinguished. No turn is assumed to carry products. No group, return equation or comparison of bracketings is assumed.

**Theorem.** If any edge can be taken to any other edge by a permutation of the six sites lifting to a symmetry of the readings and active products, the entire table is oriented concatenation up to renaming. Conversely, oriented concatenation allows all 720 site permutations.

This leaves $Q_8$ on every triangle and forces the [64-element subgroup with cyclic centre](EDGES.md) in any faithful group realization. In particular, treating all fifteen gaps equally in the lifted table is strong enough to imply the existence of such a realization.

The hypothesis is transitivity on **unordered edges**. A different lift is allowed for every requested match. We need no prescribed action on individual readings and no compatible choice of lifts. Transitivity on sites alone is weaker. The original seven records distinguish six of the fifteen edges by multiplicity, so full edge transitivity of the reading is an additional question. It does not follow from forgetting the centre on the unsigned side.

## Count failures before assuming a return

As in [the six-turn calculation](SIXTURNS.md), let $d_{ijk}$ record reversal relative to $e_{ij}*e_{jk}=e_{ik}$, in chosen orientations. Order distinction gives $d_{ijk}=d_{kji}$. A lifted permutation $f$ can change the two names on each edge by symmetric bits $s_{ij}$. Its defining equation is

$$d_{ijk}+s_{ik}=s_{ij}+s_{jk}+d_{f(i)f(j)f(k)}.$$

Set $E(i,j,k)=d_{ijk}+d_{ikj}$ modulo two on distinct triples and zero otherwise. This is one if turning twice by $jk$ fails to flip the reading on $ij$. Renaming cancels. The three cyclic values have even parity. Their ordinary integer sum $W(i,j,k)$ is zero or two. A triangle with weight zero has quaternionic return. Weight two is exactly the dihedral case.

For each edge $jk$, sum $E$ and $W$ over $i$. Transitivity gives constants $m,n$ respectively. Summing over all ordered triples, the three terms in $W$ contribute equally by cyclic permutation, hence $n=3m$. Only four third sites can contribute, so $n\le8$.

Now fix one vertex. Sum $W$ on the five edges incident to it. Each triangle through it is counted twice, each time with weight zero or two. Thus

$$4\mid 5n,\qquad n=3m,\qquad 0\le n\le8.$$

Only $n=m=0$ is possible. Every triangle has cyclic return. [Balance.cyclic](Balance.lean) proves the complete counting argument. The same proof needs only the two constant counts for this local conclusion.

## Remove the residual sign

The bit $d$ is now symmetric in all three arguments. On four distinct sites form the sum modulo two of its four face values. This is exactly the discrepancy between the two bracketings of a path. A lifted symmetry preserves the discrepancy because each edge sign occurs twice. Complementation turns four-sets into pairs of sites, so all four-sets have the same discrepancy.

Within any five sites there are five four-sets. Adding their discrepancies gives zero because each triangle is used twice. Five is odd. The common discrepancy must vanish. The signs $s_{ij}=d_{ij0}$ away from site 0, zero on its star, remove every remaining difference. [Uniform](Uniform.lean) proves this, including transfer to complementary pairs and the explicit renaming in `Balance.uniform`. Translation of the two-reading assumptions to $d$ is the coordinate argument in [the minimum proof](README.md) and [the four cases](SIXTURNS.md). Conversely any site permutation acts on the two oriented endpoints in the normalized table.

## Keep the distinguished origin instead

The [unsigned bank](../six/SIGNS.md) permits the 72 site permutations preserving or exchanging its two triples. Even **every one** of these can lift while **no actor carries all products**. Here is the entire answer under those 72 symmetries, in the same two-reading domain. Start from the oriented solution and use two independent switches.

* $p$ reverses the output on two crossing inputs.
* $q$ reverses the output on triangles entirely inside a block.

| $p$ | $q$ | Carrying edges | Bad simple paths out of 360 | Smallest faithful group |
|---:|---:|---:|---:|---|
| 0 | 0 | 15 | 0 | 64 |
| 1 | 0 | 6 | 0 | 32 |
| 0 | 1 | 0 | 144 | impossible |
| 1 | 1 | 0 | 144 | impossible |

Here is a hand derivation. On an internal triangle all permutations lift, so all three failures agree and must vanish. On a mixed triangle its two crossing edges are exchanged by a symmetry. Their failures agree, so the internal edge has failure zero. All mixed triangles are equivalent. Subtracting switch $p$ therefore kills every failure, leaving a symmetric face bit while preserving the lifted symmetries.

The four-set discrepancies are now constant on sets split $3+1$ and on those split $2+2$. On five sites split $3+2$ the parity identity uses three of the second type and two of the first, forcing the $2+2$ discrepancy to vanish. Switch $q$ changes exactly the $3+1$ discrepancy. After removing it the rooted renaming applies. Both switches are invariant under the bank permutations. Both can be detected, first by square failures, then by the $3+1$ comparison. When $q=1$ each internal or mixed edge can be placed last on a $3+1$ path, ruling out its transport. The other rows follow from [the six-turn theorem](SIXTURNS.md).

Thus requiring all the bank symmetries alone and requiring the six internal turns alone give **different** four-case answers. Their intersection consists of exactly the two group cases. A single successful carrier under the 72 symmetries is enough to reach this intersection. Even requiring cyclic return everywhere does not cure the counterexample $p=0,q=1$.

## How many turns are enough?

For any minimum table, successful edges form disjoint complete graphs, allowing isolated sites. Indeed each successful right turn is a bijection preserving all active products, and it permutes labels by the corresponding transposition. Its inverse preserves active products too. Conjugation sends a second successful turn to the turn by its image. Two meeting successful edges therefore force the third. Success is unchanged on reversing the actor, since the comparison bit is additive. This proves closure along connected components.

In particular the five edges of any spanning tree force the entire oriented solution. Fewer cannot do this in general, since a disconnected test graph admits a nonconstant two-colour assignment constant on each component, giving a [path model](COLOURS.md) in which some turns fail.

If **any eight** distinct edges succeed, every table admits a faithful group realization. Seven is insufficient. The only component sizes allowing eight or more are $6$ and $5+1$. In the latter case the internal turns on the five sites generate all permutations of those sites on labels. Their lifts make the failures zero on every internal triangle and constant on the crossing edges of each mixed triangle. Undo the common crossing switch. The remaining face discrepancy vanishes on every four-set because each contains an internal edge that can be placed last, exactly as in [the six-turn proof](SIXTURNS.md). On a $4+2$ split the two independent crossing switches with unequal values still pass all seven internal turns and fail an alternating path. These arguments are by hand.

## Independent census

[census.py](census.py) and [its log](logs/census.txt) use the active-product equations of [paths.py](paths.py). The calculation treats all $2^{60}$ tables after order and recovery by binary linear elimination. For each of the 203 partitions it computes the dimension for transport on all internal edges, then subtracts solutions with a strictly larger support. Dividing by the 1024 distinct edge renamings gives the following counts **per fixed partition**, without dividing out site permutations.

| Exact component sizes | Edges | Classes | Classes admitting a faithful group |
|---|---:|---:|---:|
| 6 | 15 | 1 | 1 |
| 5+1 | 10 | 1 | 1 |
| 4+2 | 7 | 3 | 1 |
| 3+3 | 6 | 3 | 1 |
| 4+1+1 | 6 | 10 | 0 |
| 3+2+1 | 4 | 56 | 0 |
| 2+2+2 | 3 | 246 | 0 |
| 3+1+1+1 | 3 | 3,882 | 0 |
| 2+2+1+1 | 2 | 32,270 | 0 |
| 2+1+1+1+1 | 1 | 268,224,576 | 0 |
| 1+1+1+1+1+1 | 0 | 1,125,895,881,936,912 | 0 |

The same program independently imposes lifts of the 720 permutations, then the 72, allowing independent edge signs for each permutation. For the difference of the permuted and original tables, the lift equations determine all signs after setting the five star signs to zero by a cut. These two dimension checks address the full permutation groups. The theorem for **any edge-transitive subgroup** is the Lean argument above. All symmetry claims concern the products of a chosen reading. They do not imply that an interaction must occur.

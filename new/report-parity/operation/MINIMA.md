# How small can the counterexample be?

Compare two connected lists of the same length, both silent in total, with opposite intrinsic bits in the fixed [six-site geometry](TEN.md). Unless specified otherwise the entire list is the relation. Repeated meanings are allowed in the lower bounds. We count starting positions, before making new items.

For any two assignments, compute the joint values obtainable by the same positive construction on both. Start with the paired positions, and add componentwise sums when both comparisons are positive. This finite calculation is exact by induction on trees. Every construction in a common run must belong to this closure. Conversely [the synchronized run theorem](TOGETHER.md) realizes the whole closure and all its permitted pairs when a common starting edge exists.

| Requirement for the two histories | Minimum positions | Joint values in example | Meanings per side | Ordered positive meaning pairs per side |
|---|---:|---:|---:|---:|
| Every individual can keep acting, even preserving equality of encountered meanings | 5 | 10 | 10 | 30 |
| Every meaning occurs on both sides | 6 | 15 | 15 | 72 |
| Every ordered positive meaning pair acts on each side | 7 | 29 | 15 | 120 |
| All joint values occur | 10 | 225 | 15 | 120 |

The last line gives every particular individual every independently specified compatible pair of partner meanings, recurring in both orders. Conversely this independent partner condition, imposed at every encountered joint value, forces all 225. Any two edges have a common positive neighbour. For equal edges use any neighbour, for meeting edges use their sum, and for disjoint edges join one endpoint of each. From any joint value reach any other in two partner steps, choosing a common neighbour separately in each coordinate. The ten-position minimum is for this strong condition. The seven-position row counts coverage separately in each world.

## Witnesses

The first row uses [Sync.obl](native/SYNC.md). A second five-position example changes just two inputs and three comparisons. For the other rows the following lists and [the ten-position lists](TEN.md) suffice. Each two-digit entry is one site pair.

| Size | One | Zero |
|---|---|---|
| 5 | 01 02 03 14 15 | 01 02 23 35 15 |
| 6 | 01 12 02 03 14 25 | 01 24 35 03 14 25 |
| 7 | 01 12 23 03 02 14 35 | 24 12 23 05 02 14 35 |

## Lower bounds

* **Five.** Global silence implies even degree at each position of the internal comparison graph. Below five the only connected possibilities with an edge are a triangle and a four-cycle. Both have even length-plus-edge-count, hence bit zero by [the charge formula](../access/RELATIONS.md). This bound also holds in every fixed finite connected start with the extra dimension, since a connected odd cover of eight or more sites needs at least seven edges.
* **Six.** The zero side must use all six sites or some meanings are forever missing. Every site must have even positive degree in the multigraph of input pairs. Thus there must be at least six edges.
* **Seven.** At six, a connected even cover is a single six-cycle. The only nonempty subset of its edges summing to the empty set is the whole cycle. If two common trees have the same literal edge on this side, their leaf parities therefore differ by zero or the full list. The corresponding values on the other side differ by zero or the full six-site set. Two pairs cannot be complements on six sites. Thus one side determines the other. Coverage of both sets of fifteen meanings makes this correspondence a bijection. Coverage of all 120 ordered positive pairs would then make it preserve the comparison table, contradicting the different bits.
* **Ten.** In each coordinate the literal edges span the five-dimensional space of even site subsets. All ordered combinations span the direct sum of dimension ten. Hold the second edge fixed and add two combinations to get any edge in the first coordinate alone, since every edge is the sum of two incident edges. Repeat for the other coordinate. Since every common construction is a binary sum of its starting pairs, ten starting pairs are necessary. At least five positions must differ, since the span of all identical pairs has dimension only five.

## Fewest changed contacts

Count unordered pairs of positions with a different comparison in the two lists. Their graph has even degree at every vertex by global silence and an odd number of edges by opposite charge bits. Hence at least three comparisons change. At least two positions change, since two distinct site pairs cannot differ by the full set. The five-, six- and seven-position lists above attain both bounds.

For all 225 joint values, no vertex in the discrepancy graph can be isolated. Otherwise the corresponding two input edges would give identical comparisons against every paired generator and therefore against their entire span. The latter contains one-sided partners. Thus each vertex has degree at least two. With at least ten positions and an odd discrepancy count, **eleven** changed comparisons are necessary. The [ten-role example](TEN.md) attains eleven with only five changed positions.

## Independent finite check

[pairs.py](pairs.py) verifies all examples above and closes the simultaneous products. It also enumerates all connected relations of lengths five and six with repetitions up to site and position permutations, retaining all relative alignments between the two lists. In the special complete-five versus cycle example it checks the different task of adding extra positions outside the relation to cover all ordered contacts. One or two extra positions cannot suffice and three can. [Output](logs/pairs.txt). Run `python3 -IB pairs.py | diff -u logs/pairs.txt -`. The dimension, discrepancy and counting lower bounds are paper proofs.

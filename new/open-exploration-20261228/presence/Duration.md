# When does the present give the exact number of past acts?

[Native histories](Duration.obl) · [Exhaustive check](Duration.py) · [Output](replay.log) · [Origin assumptions](Origins.md)

Suppose all products are kept, the initial positions are unknown and that supply was irredundant. Count the productive acts, each of which adds one position. Even this restriction on the beginning does not generally give the number of acts. There is an exact threshold measured by the binary rank of the current comparison table.

**Through rank four the count is determined. Rank six permits two different counts. There are connected examples with exactly the possible counts 10k through 11k for every positive integer k.** The rank-four result uses a complete finite calculation after a general reduction. Rank six is the minimum rank. No minimality by number of positions is claimed.

## What the table itself gives

On the n named positions form a binary matrix M with one row for each productive triangle, with ones on the three positions of that triangle. This rank can be much larger than the comparison rank.

Any productive history has length at most rank M. Its successive triangles are linearly independent because the output position of each was absent from every preceding triangle. If the supply size is s then the length is n−s. Consequently every supply has at least n−rank M positions. This argument alone would permit a gap even at very low rank.

### Remove redundant names before the finite calculation

In an active profile class (one lying in a triangle), an irredundant supply contains at most one representative by [the substitution argument](Origins.md). An inactive position has to be supplied. For the active part, take the distinct profiles of supplied positions. They generate all active profiles by retaining the first appearance of each new meaning. Conversely any generating set of active profiles works by using one position per supplied profile, including the inactive positions separately and delaying spare copies until every profile is present. Delayed copies can be produced using the two other members of a triangle. These two implications preserve inclusion minimality under the correspondence.

The rank formula respects the same reduction. Adding a spare copy in an active class adds one independent relation to M. Subtract a triangle row for the old representative from the same triangle for its new copy. The result is one on those two positions alone. This difference and the old rows span all the new triangle rows. Each extra copy thus raises both rank M and the length by one. An inactive extra position raises neither. Zero rows are inactive.

### Rank at most four

The binary span of the comparison rows carries a nondegenerate alternating pairing by [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). Embed a space of rank two into one of rank four by adjoining an orthogonal pair. The rank-four space is the space of even subsets of six points modulo complements, paired by intersection parity. The even subspace has dimension five with radical spanned by the all-ones vector. Every nonzero class has one representative of size two. Thus the distinct nonzero profiles form a subset of the fifteen edges of a complete graph on six vertices. Productive triples are exactly its graph triangles. This representation was used for the full set in [the preceding origin study](../events/Birth.md).

There are 32,768 subsets, falling into 156 classes under the permutations of the six points. [Duration.py](Duration.py) exhausts those classes. For each representative it evaluates every possible supply by descending subset order. The full set succeeds. Any proper subset succeeds iff it contains two members of a present triangle whose missing third member leads to a successful larger subset. A successful supply is irredundant iff all single deletions fail, by monotonicity. For every representative the only size obtained was n−rank M. Hence every irredundant history through rank four has **exactly rank M productive acts**, including with arbitrarily many repeated positions.

## Rank six

Use six-bit vectors with the three paired binary axes (0,1), (2,3), (4,5), numbered from the low bit. The following decimal names are masks.

    X = {1,4,11,18,19,20,26,28,32,35,38,39,48,50,55,57,60,61}
    A = {4,18,26,28,32,38,61}
    B = {4,26,28,35,38,48,57,60}

X spans the whole six-dimensional space. The eleven productive triangles are independent. The following two lists give the new positions in order, writing each product as the two positions compared.

| Step | Starting with A | Starting with B |
|---:|---|---|
| 1 | 4 + 61 = 57 | 4 + 57 = 61 |
| 2 | 18 + 32 = 50 | 35 + 48 = 19 |
| 3 | 50 + 57 = 11 | 26 + 61 = 39 |
| 4 | 38 + 50 = 20 | 38 + 39 = 1 |
| 5 | 26 + 61 = 39 | 1 + 19 = 18 |
| 6 | 38 + 39 = 1 | 28 + 60 = 32 |
| 7 | 1 + 18 = 19 | 18 + 32 = 50 |
| 8 | 28 + 32 = 60 | 50 + 57 = 11 |
| 9 | 11 + 60 = 55 | 11 + 60 = 55 |
| 10 | 20 + 55 = 35 | 35 + 55 = 20 |
| 11 | 19 + 35 = 48 | |

Every displayed sum is binary XOR of positive partners. [Duration.obl](Duration.obl) checks both productions and the equality of the entire final profile lists on all six basis probes. Those probes are reference coordinates for the calculation. The compared operands use only the specified supply and earlier products.

Irredundancy requires ruling out **every alternative order** after a deletion. Closing what remains after omitting each starting position in increasing order gives these counts of unreachable positions.

    A     6, 8, 5, 5, 8, 6, 9
    B     9, 8, 6, 7, 7, 7, 9, 6

In particular no single deletion works. The [closed-subset criterion](../events/Birth.md) proves that every failure of this complete closure excludes all orders. Exhausting the 262,144 possible supplies gives 8,974 irredundant sets of size seven and two of size eight. Both eight-position sets include 4.

The reason simple information counting can fail is visible in B. Among the eleven independent triangle equations only ten need to be enacted. A linear relation among the eight inputs does not necessarily give an executable production order for replacing one of them. The equation skipped by this particular history is 20 + 38 = 50.

## Connected expressions with an arbitrary spread of past lengths

Take k copies of this example. Share the binary plane on axes 4 and 8 and give each copy its own other two orthogonal planes. The comparison rank is 4k+2. Only the position 4 belongs to the shared plane in X. Identify its copies. Every other position has a nonzero part in exactly one private block. Adding two positions from different private blocks produces a vector with two private parts, absent from the final list. Consequently every productive triangle belongs to one copy. The triangle system is connected, since each original block is connected by its triples and they share 4.

There are 17k+1 positions. Choosing A or B independently per copy gives an irredundant supply including 4. Dropping a private starting position cannot be repaired outside its own block since the common item was already present. Dropping 4 leaves no block able to produce the first copy of it by the deletion test. Choosing B in j blocks gives exactly 11k−j acts.

No higher count is possible because the 11k triangle rows bound the length. To see that no lower count is possible, take any irredundant supply. If 4 is supplied, each block together with 4 is locally irredundant. A local redundancy of 4 would also let the entire system recover 4 from that block, contradicting global irredundancy. Thus there are at most seven private seeds per block. If 4 is absent, some first block produces it. That block has an irredundant local supply omitting 4, of size at most seven. Each remaining block can be completed with 4. Minimize its supply after adding 4. No private seed can then be removed by global irredundancy, since the first block still supplies 4. Whether or not 4 survives this local minimization, at most seven private seeds remain by the two eight-position cases. Hence the global supply has at most 7k+1 positions, proving the lower bound 10k.

All these statements are conditional on the same permanent production and origin assumptions. Free initial supply restores the zero-act explanation. No clock or obligation to act follows from the duration formula.

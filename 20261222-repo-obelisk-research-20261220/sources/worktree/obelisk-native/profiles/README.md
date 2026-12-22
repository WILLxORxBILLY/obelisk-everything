# How many cells can pass the same endpoint test?

**Five occurrences can admit six pairwise compatible cells.** Each pair can be completed to the required endpoint totals. The six cannot occur together. Five is the smallest row length where this happens without allowing any cell to occur twice.

This paper proof starts with the [locked setpoints](../../../obelisk-v6/core/Obelisk/Primitives.lean#L55-L66), the [cell criterion](../../../obelisk-v6/core/Obelisk/Pairs.lean#L49-L72) and [separate endpoint totals](../../../obelisk-v6/core/Obelisk/Pairs.lean#L105-L127). Fix one meridian and any finite list of ordered depths in $(0,1]$. A cell is exactly a pair $(i,j)$ with $i\le j$. A row has $k$ unit occurrences. Its prescribed radial and vertical counts are nonnegative integers $r_i,c_i$ with both sums $k$. A table means the multiset of cells in one row. Repeated names in different rows must receive the same cell. The choice to ask for simultaneous realization is additional to the geometry.

## Start with one strict cell

Take $C=(a,b)$ with $a<b$ and its two setpoints $A=(a,a), B=(b,b)$. Use the separate endpoint totals of $A,C,B$ in each triple. Those totals force every endpoint to be $a$ or $b$. The two counts at radial $a$ and vertical $b$ are both two. Since the [fourth corner](../../../obelisk-v6/core/Obelisk/Geometry.lean#L71-L81) $(b,a)$ is inadmissible, the corresponding two indicators can only be $10,11,01$. The counts force one of each. Allowing the fourth corner admits the alternative $C,C,(b,a)$ with identical totals.

Evenness of both indicator sums already suffices on this three-cell domain. If one sum were zero, the other would be three. Thus sharing names across rows gives exactly the [two binary coverings](../../inevitability/critical.md) of the incidence matrix. No independently selected color labels are required.

## A cut gives the exact number for two shared positions

Take $k\ge2$. For every edge of a simple graph put its two endpoint names in a row with $k-2$ fresh private names. Prescribe the same profile in each row. Two cells are compatible when they can occupy those two positions in one row, counting both copies if equal.

Let $h_i=\sum_{j\le i}(r_j-c_j)$. A negative prefix is impossible. Otherwise give these directed arcs the indicated flows and delete all zero arcs.

| Arc | Flow |
|---|---:|
| $S\to i$ | $r_i$ |
| $i\to i+1$ | $h_i$ |
| $i\to T$ | $c_i$ |

Every table decomposes this flow into unit paths. Conversely integral flow conservation at each level allows paths to be followed from $S$ to $T$ and subtracted one at a time. A path entering at $i$ and leaving at $j$ is exactly one cell. **Several specified cells fit together iff their paths use no arc more often than its flow.** Subtract those paths and decompose the remaining flow. This also proves sufficiency of nonnegative prefixes.

Call arcs of flow one unit arcs. Two cells fit together iff they share no unit arc. A path without a unit arc can be used twice. In that case give every graph vertex that cell, and complete each edge independently.

Otherwise put capacity one on every unit arc and unlimited capacity on the others. The number of arcs plus one suffices in place of infinity since removing all unit arcs disconnects $S$ from $T$. Let $\lambda$ be the minimum cut capacity.

**Theorem.** Realization is equivalent to proper $\lambda$-colorability of the graph. Moreover $\lambda$ is the largest size of any pairwise compatible family.

* Every path crosses a forward cut arc. Assign it the first such arc as its color. Two cells with the same color cannot share a row.
* An integral maximum flow gives $\lambda$ paths, each pair sharing no unit arc. These cells implement the $\lambda$ colors. Any adjacent pair can be completed privately. For completeness, integer augmentation terminates since the value is bounded by the number of unit arcs. At termination, vertices reachable from $S$ in the residual network give a cut with all outgoing arcs saturated and incoming arcs empty, proving equality.

The cut is polynomial to compute. Deciding whether a supplied graph admits its colors is a separate problem. For a fixed feasible profile the graph problem is trivial with a repeated cell, solvable by bipartiteness at $\lambda=2$, and NP-complete at every $\lambda\ge3$. For the last claim use [the three-color compiler](../../inevitability/boundary.md) and add a clique of $\lambda-3$ new vertices adjacent to all old ones. Here and below the row list is explicit.

## When does the cut grow?

Assume no duplicate is possible. The original flow is feasible for the new capacities, so $\lambda\ge k$. Its residual network can travel forward on arcs of original flow at least two and backward on every positive arc. A simple augmenting path starts at a repeated radial bin $i$ and ends at a repeated vertical bin $j$. Traveling forward all the way, including $i=j$, would yield a duplicable cell. The only other possibility on a line is travel backward. Therefore

$$
\lambda>k\quad\Longleftrightarrow\quad
\exists j<i,\quad c_j\ge2,\quad r_i\ge2,\quad h_j,\ldots,h_{i-1}>0.
$$

**Sharp range.** Every integer from $k$ through $\max(k,2k-4)$ occurs, and none outside.

For the upper bound suppose $\lambda>k$. Let $R$ and $C'$ be the total masses in repeated radial and vertical bins respectively. Both are at least two. At most $2k-R-C'$ paths in a maximum flow can use a unit arc at either endpoint. Among the remaining paths each repeated source bin can occur at most once. Indeed two paths from that bin to repeated sinks share the prefix through the nearer sink level, and that prefix must contain a unit arc to prevent duplication. The same argument applies backward to repeated sinks. This adds at most $\min(R,C')/2$ paths. If $R+C'\ge5$ the total is at most $2k-4$. If both are two, the sole repeated sink precedes the sole repeated source by the residual criterion, so no such additional path exists.

For $k\ge5$ put $t=k-2$. Take $t$ consecutive radial ones followed by a two, and a vertical two at level $t$ followed by $t$ ones, padding other entries by zeros. No duplicate fits. The $t$ cells ending at the early two and the $t$ cells starting at the late two are pairwise compatible. For $k=5$ these are
$$
(1,3),(2,3),(3,3),\quad (4,4),(4,5),(4,6).
$$
Their profile is $r=(1,1,1,2,0,0)$ and $c=(0,0,2,1,1,1)$. The complete tables number nine. To realize gain $g=\lambda-k>0$ start with this construction at size $g+4$, then append isolated diagonal singletons to reach the desired size. Each singleton adds one to both numbers since the intervening flow is zero. All diagonal singletons realize gain zero.

**Uniqueness is different.** Already the [two preparations](../../../obelisk-v6/core/Obelisk/Pairs.lean#L129-L142), rescaled to unit occurrences, give two tables with no duplicate and $\lambda=k=2$. In general form a bipartite graph of radial and vertical bins with an edge for each possible cell. The table is unique iff that graph is a forest. Leaves force their sole entries. Conversely the average of all tables is strictly positive on all possible cells. An alternating perturbation around a cycle gives two different nonnegative real tables. Each is a convex combination of integer tables, since a fractional entry in an integer-margin table forces a second fractional entry at each incident bin. Follow fractional entries to a cycle and perturb in each direction until an entry first reaches an integer. Both new tables have fewer fractional entries and the initial table lies between them. Induction proves the assertion.

## If every position may be shared

For a fixed feasible profile of size $k\ge3$, general row gluing is NP-complete unless the profile consists of one cell repeated $k$ times. The exception admits a constant solution. If no duplicate fits, the graph reduction already proves the result. A duplicate trivializes that particular reduction but need not simplify general sharing.

For the remaining case take the finite set of possible cells with the relation of legal ordered rows. Choose a self-map preserving all legal rows with smallest possible image $D$. Its restriction to $D$ is bijective, otherwise iterating shrinks the image. A power therefore fixes $D$ pointwise and retracts the full relation onto the induced relation there. Every row-preserving self-map of $D$ is bijective, by composing with this retraction, and hence an automorphism by finiteness.

One can now use constants from $D$ in a reduction. Add one named anchor for each element of $D$ and every legal row on those anchors. Any solution can first be retracted to $D$ and then transformed by the inverse of the induced anchor automorphism. All anchors then have their intended values. Conversely any solution with those constants supplies a solution with the anchors. The fixed diagram has constant size for this profile.

Retract a row with a duplicate. It still has a duplicate and cannot be constant, since the profile is nonconstant. Write its first three entries as $A,A,B$ after permutation, where $A\ne B$. Fix its last $k-3$ entries by anchors. At an endpoint where $A,B$ differ, the resulting three open positions must exhibit the endpoint of $B$ exactly once. Conversely any Boolean triple with exactly one true is realized by placing $B$ there and $A$ elsewhere. This implements the same Boolean predicate on shared names. Reduce three-coloring by requiring exactly one of three color indicators at each vertex and, for each color on each edge, exactly one of the two endpoint indicators and a fresh slack bit. That last condition forbids using the same color twice. A list of selected cells is a polynomial certificate.

Even repeated names within a row can be eliminated. Force two names equal with two rows sharing their other $k-1$ fresh names. Subtracting the common totals forces the same remaining endpoints, hence the same cell. Every possible cell admits witnesses. Use fresh equal copies for repeated positions.

## Replay

Run `python3 -B check.py` with Python 3.9 or later. [The saved output](check.log) records an independent enumeration of cell multisets for 80,024 margin pairs, comparison against the path test, and explicit clique and cut witnesses. It also checks the sharp-range constructions through $k=30$. The general claims above are written proofs. The checks cover finite examples of the flow and uniqueness statements, outside the Lean registry.

# The exact cost of seeing a history

## B.1 Acquisition contract

The layout, target, call boundaries, actor lettering and valid language are known. The chronology of the successful addresses is hidden. One read is one noiseless answer $B(g,x_k)$ from an unchanged resident $g$ and the actual target after successful cut $k$. Allow several reads at the same cut, with arbitrary classical processing. No rewind. A whole-grade read is a separate unit. These are conditional costs. The gate does not grant a reader, authenticated clock, or address permission.

The affine offset $B(g,z)$ is known. The remaining mask has bits $B(g,A),\ldots,B(g,D)$ least significant first. Complementing a mask changes a known cut parity, so use representatives 0 to 7 and drop constants. The H actors supply 1,2,4,7. Each layout has a subset of extra masks 3,5,6. The alternative of a hidden layout is treated for the two published words in [the native study](native/Native.md).

## B.2 Sharp classification

Read each pair below as adaptive worst case followed by fixed minimum. A fixed panel may be sorted chronologically. These bounds are for one block.

* On the two words a single calibrated read suffices, for example any H member hitting their difference. Such a member exists by nonsingularity on the four-space. Zero fails.
* On the 16, two whole grades suffice and are necessary for either problem. For $148$ of $270$ fixed layouts with 3 or 6, the scalar sign cost is $(2,2)$. Otherwise it is $(4,4)$. History costs $(4,4)$ throughout. These are the supplement's parity and two-coordinate tests at 2 and 6. Each half has two free bits. Only a joint parity row on each half can avoid reading both bits, and no cut depends on both halves.
* On the 44, either problem costs $(3,3)$ whole grades. Take cuts 2,4,6. With mask 5 and at least one of 3 or 6, the scalar sign costs $(4,4)$ and history $(6,7)$. This holds in three layouts, also with all possible masks. In the other 267, sign costs $(5,6)$ and history $(6,8)$. Thus even unrestricted binary linear comparisons at individual times do not realize a fixed six-bit code. Adaptive reading reaches the six-bit cardinality bound on every layout.

## B.3 Finite proof by two independent recursions

Use [the optimal schedules and trees](access.json), [certificate generator](access.py) and [all minima](access.log). Rows index the ordered subsequence of the 44 in the declared language. A node stores a cut and mask, then a branch for each nonempty compatible set as an integer bitset in decimal. A leaf identifies a representative, sufficient for the requested answer. Mask 0 in the whole-grade experiment denotes a grade.

For a nonempty set $S$ of still possible histories and earliest allowed cut $t$, stop at zero if the answer is constant. Otherwise minimize
$$
 1+\max_{y:\, S_y\ne\varnothing} F(S_y,k)
$$
over splitting tests at $k\ge t$, with $S_y$ the compatible subset for that answer. Omitting nonsplits is harmless. An earlier identical split dominates a later one because the suffix menu contains the later one. Pruning when an attained child already precludes improvement cannot lower the minimum. Strict subset induction proves optimality, including all adaptive choices. An independent walk verifies the tree depth, time direction and leaves.

For the fixed case form the set of distinguishing tests of every pair with different required output. A successful panel must meet every such set and this suffices. Drop supersets and branch on each test of the first remaining set, removing the sets hit. The empty family has cost zero. This strictly decreasing recursion gives the exact minimum and a panel. Repeated independent legal choices in $l$ blocks require the sum of the adaptive worst-case costs even for cumulative parity. On any branch an ambiguous completed block can be flipped with all other blocks fixed. A worst-case branch can therefore be chosen successively in every block. The final parity needs just one stored bit, whereas ordered broad history requires $\lceil l\log_2 44\rceil$ bits. A legal supply of repeated blocks and a way to reset or export other evidence are extra hypotheses.

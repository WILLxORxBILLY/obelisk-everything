# Every independent answer except the one in question

Take the [ten positions](TEN.md). Suppose the starting table is unknown. There are 45 unordered entries. Consider **all** symmetric zero-diagonal Boolean tables before imposing any geometrical or relation promise.

The [same 44 successful acts](logs/rank.txt) narrow $2^{45}$ tables to exactly two. They are the original L and R, with 25 and 26 edges. Eleven entries differ but only **one independent choice** remains. In the fixed six-site geometry both are globally silent and that choice is precisely their opposite intrinsic bits.

From then on there is an infinite continuation with all the [participation and coverage properties](TEN.md). Every later finite prefix and the entire infinite transcript remain compatible with exactly those two tables. Each side could settle the issue with just **one more successful act**. From the left, positions 0 and 4 can meet. From the right, positions 0 and 7 can meet. Neither contact has yet occurred and neither will occur on the shared continuation.

## Why 44 is optimal

Label each tree by the vector of parities of its leaves in the ten positions. The two operands of a positive act have vectors $u,v$. For an unknown comparison table $G$, this event says

$$\sum_{i<j}(u_i v_j+u_j v_i)G_{ij}=1 \quad\text{over }\mathbb F_2.$$

This is one linear equation. Presence and freshness are properties of the ordered syntax. Given the [four permission premises](FAIR.md) there is no other table constraint in the event. Replaying a fixed finite history is exactly satisfying all its equations. Any table with a witnessed positive edge is realizable on a formal basis with its alternating matrix and unrestricted permission. At length zero even an empty table can be realized inside a larger frame with an active pair elsewhere.

Consequently $k$ acts leave at least $2^{45-k}$ tables whenever the history is possible. The lower bound of 44 for leaving two is attained here. This counts alternatives, with no probability assumption. A promise in advance, such as a six-site realization or even degrees, can reduce the initial family. No lower bound of 44 for that restricted problem is claimed.

More generally, on $n$ connected positions exactly $\binom n2$ successful acts suffice and are necessary to isolate the entire table against unrestricted alternatives. For sufficiency remove a leaf $a$ of a spanning tree and first certify all entries on the remaining connected graph by induction. Take a shortest-path tree rooted at $a$ in the full graph. Starting at $a$, build the successive left-associated products along the paths, one per other vertex, reusing the path to its parent. Only the predecessor meets the next vertex along a shortest path. Each successful act at vertex $j$ fixes $G_{aj}$ since all remaining terms in its equation are already known. This adds $n-1$ acts. Each is fresh because it contains the removed vertex and ends in a distinct final role. This is a history certificate. The [single-tree theorem](../access/POSITIVE.md) concerns a different output requirement.

## Checks

* [Last.lean](Last.lean) expands the actual nested operands using bilinearity. `Last.only` proves the 44 replies force one of two complete tables in **any** frame. It splits on entry $(0,4)$ and derives each of the other 44 entries. `passL` and `passR` verify both possibilities against the ten concrete roles. No rank computation is trusted for this implication.
* [Prefix.lean](Prefix.lean) checks the index sequence, positive replies on both sides and freshness of the trees. `Last.active_prefix` places the exact stage-44 record inside a pair of infinite runs satisfying `Ten.Active`. It uses the existing unrestricted permission example. `splice` proves how to prepend a finite history to a continuation without changing the set of expressions that eventually occur.
* [rank.py](rank.py) independently performs binary elimination to find the 44 gates. [prove_rank.py](prove_rank.py) regenerates the first Lean file and checks that the second has the same sequence. This cross-file comparison is in Python. The counting bound, general $n$ construction and inference about all later compatible tables are hand arguments.
* [Last.obl](native/Last.obl) uses the same ordered products on each side, checks all 88 positive comparisons and verifies both distinguishing contacts. The latter are tests of the alternatives outside the shared history. [Six judgments, six reversal controls, 105 dependency reports](native/last.log). [Native replay limitations](INDEX.md#native-checks).

[Back to the question](README.md)

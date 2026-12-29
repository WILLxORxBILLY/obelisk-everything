# Exactly how close is a revealing act?

Suppose two assignments to the same roles have comparison tables $G,H$. Use only actual positive products, keep every operand and count each **new** ordered construction once. We ask for the shortest history possible on $G$ and impossible on $H$. There is no charge for consulting a table in the proof. No such consultation is an act in the history.

**The answer is the shortest distance in $G$ between endpoints of any disagreement.** Take the minimum over all unordered pairs where $G,H$ differ, with infinity for disconnected pairs or no disagreement. Distance means number of positive edges along a path. The answer is directional.

* A positive edge of $G$ absent from $H$ gives cost one.
* If the only changes add edges, a new edge across a gap of length $d$ can be exposed on $G$ with $d$ successful acts, taking the shortest such gap.
* If all changes join different components of $G$, every history of $G$ can be replayed on $H$. This follows for infinite histories too by checking each finite prefix. An arbitrary bound on the length is allowed.

For instance, in [Sync.obl](native/SYNC.md), L can exclude R in one step with roles 0 and 2. In reverse the minimum is two. Combine 0 and 1, then their product with 2. On R, B meets BC. On L, AB misses C. The products and the two rows are in the [native bank](native/Sync.obl). This distinguishes the specified alternatives. [Evidence against an entire family](../access/native/FIRE.md) is a different question.

## Why the formula holds

Let $s_0,\ldots,s_d$ be a shortest positive walk with disagreeing endpoints. It has no shortcuts in $G$. Form the successive products $[s_0,s_1],[[s_0,s_1],s_2],\ldots$. Only the immediate predecessor meets the next position, so every step succeeds by bilinearity. For $d>1$ every comparison on this walk except the endpoints agrees across tables by minimality. The extra edge in $H$ cancels the final positive reply. For $d=1$ the step itself is the difference.

For the lower bound, label each role by distance in $G$ from one fixed role, capped at $d$. Give each tree the interval from its lowest leaf label to its highest. Intervals of two positive operands overlap or are at most one level apart. Indeed some pair of leaves across the operands must be positive, by bilinearity. Combining those intervals therefore crosses at most **one** level boundary that neither child already crossed. After $k$ acts, all trees together cross at most $k$ different boundaries, even with arbitrary reuse.

If a step fails on the other assignment, some leaf pair across its operands must disagree. Use the first such leaf as the source of the distance labels. The new tree spans levels zero through $d$. This costs at least $d$ acts. When no disagreement has finite distance, apply the argument with arbitrarily large caps. Keeping the tags makes relabelling injective, so replay also respects freshness.

[Exact.lean](Exact.lean) (Lean name `Distance.cost_iff`) gives the equivalence for **every** budget, including zero, with no connectivity or silence premise. The definitions use a single frame, the [four permission premises](FAIR.md), initial lists of leaves and an involution changing values at each position. Distinct position tags allow any two assignments. [Walk.lean](Walk.lean) supplies distances and [Distance.lean](Distance.lean) proves the interval count and replay. [PathCost.lean](PathCost.lean) builds the path and proves failure of its last gate on the other side.

## No deadline, even when evidence is close

`Distance.persist` gives one fixed distinguishing tree, available in **at most the same budget after any finite history on the first input**. Use any previous products already made. Hence for distinct connected tables there are finite continuations revealing either side from every common prefix. By [the first-act boundary](BOUNDARY.md), each nonempty common prefix also has an infinite extension keeping both possibilities alive.

In the topology of histories where a finite prefix specifies a neighbourhood, the revealing runs on either connected input form an open dense set. Evidence persists, and every prefix extends to evidence and then to an infinite run. Thus the runs that conceal the difference forever form a closed set with empty interior. The same argument for the [whole-table certificate](../access/POSITIVE.md) applies to the bit of a connected relation in a fixed geometry. These are hand consequences of the finite statements. They assert no probability and impose no selection mechanism.

## Costs grow without bound even on opposite bits

For each $d\ge2$ use a cycle of $2d+1$ positions for $G$. Add every edge of circular step $d$ to get $H$. These $2d+1$ extra edges form another cycle since $d$ and $2d+1$ are coprime. Degrees in both graphs are even. The first cost is $d$, the reverse cost is one. Every original edge is shared.

Here is a realization as two globally silent lists within **one** finite ambient geometry for each $d$. For each graph take the binary vector space on its vertices with its adjacency matrix as alternating form. Quotient by the radical and place the two resulting spaces in their orthogonal direct sum. Use all nonzero vectors of this sum as the ambient start. It is connected since two distinct mutually silent nonzero vectors have a common positive neighbour by nondegeneracy. Every vertex has a neighbour so its image is nonzero. In each graph the sum of the vertex images is zero by even degrees.

For any quadratic refinement $Q$, the marking $1+Q(x)$ on nonzero points respects positive products. It is extra since it violates additivity on a pair of distinct silent points, available across the two summands. Summing the marks gives length plus edge count modulo two, by expanding $Q$ on the zero total. This gives zero on $G$ and one on $H$, hence the [intrinsic relation bits](../access/RELATIONS.md). This family is a hand construction. The initial actors for each history are just its listed roles. Neither role list is required to generate the whole ambient geometry.

[Verification index](INDEX.md)

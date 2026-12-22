# A clock-free chain and its exact maximum number of contacts

This is a different realization of the equality-controlled operation. A site carries an ordered pair (aᵢ,bᵢ) from the four-state chart, with opposite parities. A contact is B on that pair when aᵢ ≠ aᵢ₊₁. Every step may select any enabled site. The rightmost pair supplies a fixed current reference and has no outgoing contact. Adjacent updates can read a value the other has just changed. Only one elementary crossing and its guard are treated as a single update.

The sign dᵢ = aᵢ−bᵢ mod 4 is 1 or 3. It is conserved. In one update

    (aᵢ,bᵢ) ↦ (aᵢ+dᵢ,aᵢ).

Against a fixed right neighbor the first label therefore reaches the neighbor's label within three changes. The full terminal pair is then determined by dᵢ. On T from the [main result](Report.md), the two outer labels are odd, so this requires zero or two changes. For a general mixed pair this explains precisely why the current equality guard suffices to act even though it does not tell the eventual number of contacts. [Native calculation](native/asynchronous.log)

## Maximum over all orders

Use least nonnegative residues only when reducing modulo four. Put

    mᵢ = dᵢ(aᵢ₊₁−aᵢ) mod 4,           i = 1,…,n−1
    kᵢ = dᵢdᵢ₊₁ mod 4,                 i = 1,…,n−2.

The first counts the steps to the current neighbor because dᵢ is its own inverse. A move at i reduces mᵢ by one. It replaces the left neighbor's m by (mᵢ₋₁+kᵢ₋₁) mod 4. All other entries stay fixed. In particular a single move increases the left m by at most kᵢ₋₁.

Define ordinary integer weights w₁ = 1 and wᵢ = 1+kᵢ₋₁wᵢ₋₁. Then

    P = Σ wᵢ mᵢ

is exactly the maximum remaining number of effective moves. Each move decreases P by at least one. Choosing the leftmost enabled site always decreases it by exactly one, since the m immediately to its left is zero, so no wrap occurs there. Zero is attained precisely at a common first label. Every maximal sequence of changes reaches the same full terminal configuration with pairs (aₙ,aₙ−dᵢ). No fairness condition is needed if steps always change a pair. If idle steps count, they can delay progress indefinitely.

Equivalently, put Nₙ₋₁=mₙ₋₁ and Nᵢ=mᵢ+kᵢNᵢ₊₁. Expanding the recurrence gives P=ΣNᵢ. This is the implementation used by the [independent longest-path comparison](native/asynchronous.py). The checker compares every reduced state on chains of 2–6 pairs, 18,724 states in total.

| Pairs | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|
| Largest P | 3 | 15 | 54 | 174 | 537 |

All orientations equal gives maximum 3n(n−1)/2. Alternating orientations give maximum 3(3ⁿ−2n−1)/4, attained when every m is 3. Any choice of m and orientations has a realization by starting on the right and solving back for aᵢ. In either case stabilizing right to left needs at most 3(n−1) effective moves. The large difference concerns order of contacts, with no assumption about elapsed time.

With m=(0,1) there are two or four possible moves in the longest execution, according as the orientations agree or oppose. One relational bit is necessary and sufficient to distinguish those maxima. This is a way to observe the relative alignment of frames through the available continuations. It presupposes the indicated control of contact order.

# What the law fixes with no order at all

Agent-written, Dec 27, 2026. Not audited yet.

**The question.** `settle/SETTLE.md` ended with: the shares even out in rounds or oldest first, but "the law without an order fixes none of this". So: what does the law "every positive pair performs" fix in every order? The adherence audit of the deep pass had marked the rounds as "a session's chosen schedule, not forced" (`MEASURE-FROM-THE-PROCESS.md` line 13), with the reason that merging orders needs "a proved interchange law", which turns do not satisfy (F19).

**Setting.** An item is how it was made (F13, F14): a start item, or [u, v] made from two items. Results are kept as new items, and nothing is replaced (decision 2). A run is a sequence of single acts (F20), each by a present item on a present item that it is other to. A run is complete if no positive pair of present items waits for ever.

**D1. Every complete run makes exactly the same items.** They are all the items whose every act was on a positive pair. [Lean, any start, any size: `same_in_every_order`. Known before: `noclock/NoClock.lean`, `same_items`]

**D2. Depth is a fact about the item, not about the run.** Depth is the longest chain of acts behind an item. In every complete run, the items of depth at most d are the same finite list, each made once: the items of round d. [Lean: `rounds_are_depth`, `once`] Their counts by meaning obey the round rule. [Lean: `round_rule`]
So the rounds are not a schedule. They are the law's own items, sorted by depth. The interchange that was missing holds here, because an act adds an item and changes no other.

**D3. So the results on rounds need no order.** Among all items of depth at most d, as d grows: with more than three meanings that hang together, every share tends to exactly equal; with one pair from x and y, the shares flip for ever. (`settle/SETTLE.md`, R, and `CHAIN.md` step 58)
What does depend on the order is only the running tally: what is present after t acts.

**D4. Sorted by size, nothing is forgotten.** Size is the number of start items that went into an item, counted with repeats. It is a fact about the item too. Let a_n(w) be the number of items of size n that mean w, and A(z) = sum of a_n z^n. Then A = z x_0 + M(A), with M the round rule. Let z_c be the largest z where this has a finite solution, A_c the solution there, and K(y) the table with entry y(w + v) at (w, v) when w and v are other, else 0. [Written proof, not in Lean]
1. At z_c the largest eigenvalue of 2K(A_c) is 1. Its eigenvector v, all entries positive, gives the shares among the very large items: A'(z) tends to the direction of v as z tends to z_c. (If the sizes do not alternate, the shares at size n tend to v as well: the known theorem of Drmota, Lalley and Woods.)
2. K(A_c) v = K(v) A_c. So 2K(v) A_c = v, and the start is proportional to A_c - M(A_c). **So whenever K(v) can be inverted, the shares of the very large items give back the shares of the start exactly.** On one pair it always can: its determinant is 2abc, where a, b, c are the entries of v.
3. With all nonzero meanings reached (any number of pairs), the shares by size end equal only if the start was equal. Reason: if v is equal everywhere, then the sum of A_c over the things other to w is the same for every w. The table of otherness on the nonzero meanings can be inverted, so A_c is equal everywhere, and then the start is.
[Computer: one pair, four starts, counted to size 120; two pairs, 14 unequal starts: none ends equal, and the start is recovered to 5 decimals where tried]

**D5. One pair is a triangle.** There 2K(A_c) v = v reads a = 2(q c + r b), and its two mirrors. These are the projection rules of a triangle with sides a, b, c. So the shares of the very large items are the sides of a triangle, and the amounts at z_c are half the cosines of its angles. [Algebra; 60 random starts]

| Sorted by | More than three meanings | One pair |
|---|---|---|
| depth (longest chain of acts) | equal; the start's amounts are lost | flips for ever |
| size (start items used) | the start's amounts can be read back | the start's amounts can be read back |

**So (my reading).** The law needs no order to fix what there is. "Does it forget?" has no answer until one says how what there is gets sorted. By depth it forgets amounts. By size it does not.

**Limits**
- The law is a premise (`CHAIN.md` step 79). "Complete" is a premise: no pair waits for ever.
- "No copies": doing the same pair again makes the same item (F14). If a repeat made a second item, D1 would fail.
- Nothing here says that depth or size is Obelisk's own way to sort. Both are read from the derivation, which decision 4 does not let the law itself read.
- D4.2 for more than one pair needs K(v) to be invertible. It was in every case tried. Not proved in general.

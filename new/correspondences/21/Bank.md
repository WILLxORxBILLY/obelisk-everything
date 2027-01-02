# One address word, two independent outcomes

## The simultaneous production theorem

E and U here are the two original comparison tables in native root coordinates. Integer masks use the low bit first. Each world begins at the **same root indices**. The actor of every contact is the current immediate predecessor. Every address is fixed in advance. The chart is stable but its identity is never read. A requested result is a pair $(a,b)$ of charge-one grades, the first in E, the second in U. Nothing says they are the same geometric vector under change of basis.

**Nine sites are necessary and sufficient on an isolated directed path.** Prepare

$$1,\ 2,\ 4,\ 8,\ 64,\ 128,\ 16,\ 32,\ 1.$$

For **each** of the 14,400 pairs there is a single word of at most 1,471 attempts which restores the first eight slots in both worlds and delivers a in E, b in U. The result can act on a further target and then be unprepared by the reverse word. This gives an arbitrary pair of transvection instructions on a downstream resident for at most **2,943** attempts. These are upper bounds. A separate compiled word is selected for each pair. This is neither an oracle for a hidden table nor a simultaneous physical execution.

**Ten consecutive sites are necessary and sufficient for a sliding window on a repeating root tape**, requiring the same property from every starting position, with no access outside the window. Repeat the first eight displayed roots periodically. The upper bound for the ten-site address word is 1,783. The compiler knows the starting phase. It does not read the chart. If the chart is known before preparation, nine suffice at every position with a chart-specific root cycle.

**Lower bounds.** If the last site starts at x, all its exits lie in x plus the span of strict ancestors' initial grades. In each chart the 120 grades affinely span eight dimensions: the eight roots span the odd-weight hyperplane affinely and 3 is an additional even-weight charged grade. Thus at least eight independent ancestors are essential. In a nine-site working window the first edge must be positive in both charts. Otherwise the first grade never affects the tail, leaving at most seven effective ancestors. Every consecutive pair must therefore be hot in both charts on a sliding nine-site installation. The intersection root graph has components {1,2,4,8} and {16,32,64,128} and no intercomponent edge. Such a tape cannot supply eight independent ancestors. This lower bound is for **unit-root preparations**, not arbitrary synthesized starting grades.

**Constructive upper bound.** Pair the two worlds into one local alphabet. From each current grade pair at the parent, use its two turns on the child. The product proof of [Flow](Flow.md) applies without change since each such map is involutive. If a parent value costs w attempts with earlier slots restored, the edge cost in the local search is $2w+1$. Prepare the parent, act once, then undo its preparation. Even a miss incurs a cost. Use Dijkstra search at each site. To reduce the offline search [both.py](both.py) keeps the cheapest 18 actor pairs plus the cheapest representative of each E and U coordinate. Pruning can only lose opportunities. Success is certified by an explicit predecessor and a strictly cheaper proof at every retained nonseed. No optimality of these lengths is assumed.

For the first nine sites the successive attained pair counts are
$$1,\ 2,\ 3,\ 6,\ 48,\ 256,\ 729,\ 3136,\ 14400.$$
For ten sites the complete maximum costs by starting position are 1783, 1195, 1478, 1471, 1783, 1193, 1478, 1471. The certificate checker recomputes each edge from the bit forms, checks reachability of the predecessor and actor, and recomputes each cost independently. The induction gives **all** words without expanding all repeats. It also executes selected maximizers in both directions. [both.txt](both.txt) records every stage. With alphabet size K and path length l, a simple implementation has $O(lK^4\log K)$ heap work and $O(lK^2)$ predecessor entries assuming table lookups and bounded costs. The paired search here relaxes at most $18+2K$ actors per visited state. A dense witness table on 9 sites with 16-bit keys by direct address, 16 bits each for predecessor and actor plus a presence flag takes at most $8\cdot65536\cdot33$ bits. An expanded word needs three address bits per attempt, up to 4,413 bits plus length. One-word streaming, table installation and external issuance are distinct resource choices. Nine initialized slots need 72 raw coordinate bits, one duplicate root and eight directed adjacencies. No word grants access to the original physical source of those grades.

For a **single** known chart, test each cyclic order beginning at index 0. First-edge necessity forces a Hamiltonian cycle, leaving 12 E and 368 U orders. [window.py](window.py) uses all local actors and obtains full coverage on every rotation. Minimizing worst cost over these orders gives 498 E and 483 U for the particular recursive strategy that restores every parent after each letter via its own seed preparation and inverse. These are not lower bounds on general words.

## A uniform operation on changing data

A more demanding contract than producing constants is to perform an XOR without knowing the input pair or chart. Keep the root menu and the mutable control C of [Shared](Shared.md). With codes 1,2 the shortest common command is **eleven** letters. One minimizer is

~~~text
4 16 32 16 C 4 1 C 16 32 16
~~~

For its lower bound use the tuple of four conditional target values in **each** world. [dual.py](dual.py) searches the simultaneous eight-entry tuple. New layer sizes in each direction through radius five are 9, 66, 470, 3175, 21131. The two balls are disjoint, excluding length at most ten. The displayed word intersects at the next layer and works on every row, including low controls with high targets. Lean checks the word, and the native files check the two-reader transitions and six-event twins. For two readers this common implementation takes 22 attempted turns per reader and one per S, or **69 per twin** before reversal. If no grade were ever allowed to differ between these two charts at any cut of an address word, independent outcomes would be impossible: the first difference requires a differing hit bit. The algebraic resource is precisely the action on the actual comparison, including permission for a miss. This does not give exact signed transport. Changing chart mid-run or substituting the actor breaks the premise.

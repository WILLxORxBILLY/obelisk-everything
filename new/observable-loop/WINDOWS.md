# 1 · How much can happen while the receiver waits?

## Forced content

Start with the [regeneration ray](../observable-act/regeneration/WAVE.md). The site at distance d≥0 has an update count u and proof height h=d+2u, initially d. An act raises a strict local minimum by two. For d in a supplied subset G of {2,3,…} require its site two inward to be higher too. The installed phase comparisons implement both conditions. A finite legal prefix may stop. Throughout the return claim count only actual productive events. An infinite set G is necessary and sufficient for every infinite productive sequence to revisit the root. A two-sided seed has the same rule on two dense rays joined at the root. Both neighbors must pass at the root.

Let b₀=b₁=0 and b_d=max(b_{d−1}, b_{d−2}+[d in G]). Thus b_d is the maximum number of edge-disjoint installed two-edge intervals through d. Assume G infinite on each ray. Look **just after root visit k through just before visit k+n+1**. Include the n intervening root services. k=0 means initialization. For every d>0, the maximum number of changes at that site is

    U_d(k,n) = (k+n−b_d)₊ − (k−d)₊
             = min((k+n−b_d)₊, n+d−b_d).

**One window realizes all these maxima simultaneously.** Consequently for arbitrary nonnegative per-act costs λ_d (sum over sites on all rays), with S=Σλ_d and M=Σ(d−b_d)λ_d,

    sup over k and legal orders of nonroot cost = n S + M.

Use zero for the zero-length rate term even for divergent sums. This is a supremum over finite witnesses. The root service count n can be zero. In particular a single wait on the two-sided dense seed can contain exactly k(k+1) other acts. A power tail λ_d=c d^(−p), c>0, has finite S at p>1 and finite M exactly at p>2. Even the densest installation cannot reduce this exponent, since d/2≤d−b_d≤d.

## Supplied structure and proof

An edge maintains u_parent−u_child in {0,1}. At a gated vertex its last rise implies u_child≤u_grandparent−1 whenever u_child>0. Propagating these bounds when the root count is t gives the upper vector C_d(t)=(t−b_d)₊. The edge bound gives the lower vector L_d(t)=(t−d)₊.

To prove attainability, label each event by site and preheight h. It needs its own preceding event, adjacent events at h−1, and the gated grandparent event at h, ignoring everything below initialization. Necessity follows from the tests. Sufficiency follows since an adjacent site cannot pass h+1 nor a grandparent h+2 before this rise. Predecessors decrease (h,d) lexicographically. Thus any finite set closed under predecessors can be executed in topological order. The upper vector gives such a set because b increases by at most one per edge and by at least one per installed pair. It is finite since b diverges. Its next root event is enabled. The lower vector gives exactly the past including the t-th root event, by taking successive inward paths backward from the root and then earlier same-site events. That root event can go last. The lower set at k is contained in the upper at k+n. Execute the former then their difference then the next root. This proves the formula, including for two rays. It also permits every constructed finite witness to extend indefinitely.

As k increases, each count reaches n+d−b_d by k=d and stays there. Truncating at arbitrary finite distance and then increasing k proves the supremum without exchanging an infinite execution and an infinite sum. The same proof over nested windows is **not** a claim that all adjacent gaps simultaneously achieve their maxima. For the dense ray b_d=⌊d/2⌋. Sum U_d(k,0) over 1≤d≤2k−1 to obtain k(k+1)/2 per side.

## Minimum repair and next reduction

A mean load S alone gives no finite guarantee between observations. On one ray λ_d=1/(d(d+1)) and a unit weight at d=1 both give S=1. The former has unbounded single-gap cost by the harmonic series and the latter has M=1. A fixed finite horizon would miss this distinction. [Finite controls](windows.py) enumerate 255 finite paths with every gate choice through length nine, 5,355 windows and 396,611 examined transitions counting repeats. Truncation removes the last outward edge. The proof on the infinite ray does not use that boundary. [Lean](Window.lean) proves the endpoint arithmetic, not topological realizability.

For a register tolerating t unrepaired coordinate flips between root writes, substitute integer budgets for λ in the n=0 formula. If the adversary may spend any subset of each budget on distinct coordinates, with t below width, the radius-t promise holds on every such interval exactly when M≤t. Exceeding the promise alone need not make a particular decoder fail. The signal theorem addresses actual loss of detectability under a separate multiplicative contract.

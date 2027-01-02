# 90 · May the other resident change while I read it?

[Joint theorem](REPORT-89.md) · [Tree search](interlock/poll.py) · [Independent process check](interlock/delay.py) · [Lean](interlock/Service.lean) · [Native collision](interlock/InterruptedE.obl)

**Yes, with a precise test on the whole read path.** In the seven-ring implementation the price for a decision is one direct live bit, or exactly three remote actor comparisons in the worst case if that bit is unavailable. The latter permit interleaved committed turns. A depth-optimal decision for a frozen resident can authorize a move that was never permitted while the poll ran.

## The local contract

Use the two oriented roles from 89. Between decisions there is no retained cursor. A single owner on each side can read its own resident against the fixed actors, then read individual comparison bits, then issue one positive turn on itself if authorized. Owners can pause for arbitrary intervals, including before issuing. Each read sees one committed value and each actual write publishes one complete replacement. A reset discards work and cancels undelivered commands. Reusing a grant, supplying swapped operands, or writing from another interface is excluded. This is a paid local contract, extending the [separation lemma of Papers 20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/146864d6995b5d9edbce0547aefefda80f3f448c/new/correspondences/20/Theorem.md). Neither atomic multi-read snapshots nor a shared instruction position occur in it.

Holding one's own grade fixed, define D as the remote grades where this side is granted. A quiescent poll must pass exactly on D. During a poll the other side may make any number of allowed moves. D is absorbing for these moves because only this side is then granted.

**Path criterion.** A decision tree with retries implements safe one-use authorization, complete on quiescent inputs, iff every positive constant input is accepted and **no accepting transcript can be read along a path staying outside D**, including repeats and arbitrary gaps. This applies to general directed motion of the remote part with the stated freeze property.

* Necessity follows by pausing this owner between its reads and realizing a witnessing path. For the two-owner model each intervening step can be made by a fresh quiescent poll on the other side. A passing current attempt would now issue on an unauthorized state.
* Sufficiency follows by considering the first unlawful commit. All earlier remote changes followed the stated rule. The authorizing transcript must have visited D. From there no earlier lawful commit of the other owner can move the state. Seriality excludes a second write by this owner before this one. This contradicts the unlawful commit. This argument admits concurrently pending computations and arbitrary canceled attempts.
* Quiescent completeness is weaker than positive termination of every interrupted call. Stale negatives may retry. Every infinite sequence of committed hits follows the unique tour. Unbounded attempts at the disabled side, cancellation, or a stopped world need never realize even one hit.

**Exact finite algorithm.** Start with A=D and C=the complement. For a query q and answer t, replace A by its intersection with the answer fibre and C by the forward closure of its intersection **inside the complement**. Thus A tracks still-possible stationary passes and C tracks every still-possible no-grant history. A pass leaf is valid iff C is empty and a retry leaf iff A is empty. Recurse over queries, minimizing the maximum child depth plus one. Induction on the allowed depth proves optimality. These are the F15–F17 fibre test and F21 continuation applied to the actual histories. For n remote states at most 2ⁿ pairs arise, since the two masks have disjoint fixed domains. Precomputing singleton closures costs O(n(n+e)) with e edges. With a horizon H and b probes a direct bitset implementation needs at most O(H b 2ⁿ n²) bit operations and O(H 2ⁿ) entries plus the closure matrix. These are synthesis costs. A controller uses only the compiled tree.

### E collision at local Y row 51

Relative position d=r−s increases by one per hit. Y may act only at 1 or 6. Write qᵢ for comparison of X with actor i. Both readers use q₀ first. If one, accept exactly when q₁ and q₃ are both one. On zero the frozen optimum accepts on q₄=1. The safe optimum uses q₆=0 instead.

| Remote d | X row | q₀ | q₄ | q₆ | Y authorized |
|---|---|---|---|---|---|
| 2 | 102 | 0 | 0 | 1 | no |
| 3 | 108 | 0 | 0 | 1 | no |
| 4 | 77 | 1 | 0 | 1 | no |
| 5 | 89 | 1 | 1 | 1 | no |
| 6 | 27 | 1 | 1 | 0 | yes |

Read q₀ at 2 and q₄ at 5. X can take all three intervening turns. The pair of answers 0,1 imitates stationary d=1. The repaired branch cannot pass on such a path. [Service.lean](interlock/Service.lean) checks both frozen trees, this collision, every ungranted ordered triple and the two-probe impossibility. [Native](interlock/native_delay.py) checks all 23 necessary triples. The [reachable-state check](interlock/delay.txt) starts at all 49 cuts, with arbitrary scheduling of each next read, reset and commit. It finds 391 E and 401 U control states with no wrong armed writer. Quiescent-only optimization fails for three E trees. U's tie breaking already works. This difference depends on indexing.

### Cost and memory

* At a fixed local row both outcomes occur across remote rows. Zero remote answers fail. One genuine B(X,Y) is exact. With raw actor access only, the search finds worst depth three for both owners at every row. The sums on quiescent winning phases are seven probes over the five X wins and five over the two Y wins, minimized after depth. The aggregate is 84 on one ideal 49-call lap. This counts successful attempts only.
* The own actor must distinguish seven rows since the seven actions differ. A depth-three raw adaptive tree has lengths 2,3,3,3,3,3,3, meeting the binary lower bound. A simultaneous panel of three raw columns fails and four suffice by exhaustion. Thus one ideal lap takes 140 own probes plus 49 direct or 84 serial remote probes, then 49 effective writes. These are attained totals for the stated two-stage protocol with fresh successful calls. Failed polls cost up to four or six comparisons each and are unbounded. The sign audit, preparation, and opening the product are additional. Seven fixed arms per side can instead each use the ordinary hit and two more local raw tests. The [exact masks](interlock/pair.json) and exhaustive mask minimization in core.py give necessity in that grammar.
* One implementation needs at most three working bits for a tree node in a tree pruned to depth three (seven internal nodes), three bits to hold a local row index and a constant control mode. The fixed tree descriptions, writable port and pending-write mechanism cost resources. There is no inter-call phase bit. The pair admits 49 grades, requiring six bits for arbitrary pair identification. The two ordered actor-query futures distinguish all of them since both next local actors are eventually exposed. Observing only owner choices leaves seven distinguishable phases since the nonconstant length-seven word has least period seven. One current bit fails for future choice. These are separate tasks.
* In a fixed signed commissioning choose representatives along the clean lap and along the other lap with an extra minus on every move, so both representative systems close. The Y representative sign toggles on every Y hit. With φ(d)=1 at 0,1 and zero elsewhere, φ(d+1)+φ(d) equals the Y grant. Thus its sign relative to that section is φ(d) plus one initial constant. The full pair determines it. Even the Y row plus the current contact bit fails at d=0 and d=2. This is a relative signed-return statement. Single-expression absolute sign cannot be recovered from its comparisons.

## Price on every odd ring

In the notation of 89 let ℓ=min(k,m−k) and w=min(2ℓ,m−2ℓ). With the local phase known, each raw remote actor probe is a circular window of width w, up to a known complement and translation. Indeed the remote interval of k occupied links slides past two endpoints k apart up to orientation. The symmetric difference of their two length-k membership windows is a single interval of length 2ℓ. Every translate occurs. The minority grant sites alternate across positions −ℓ+1,…,ℓ−1, starting and ending with the minority. The remaining arc is one background run.

For worst serial depth D with no direct joint probe,

$$\max\{\lceil\log_2(\ell+1)\rceil,\lceil 2\ell/(w+1)\rceil\}
\ \le D\le\ \lceil(2\ell-1)/w\rceil+\lceil\log_2 w\rceil.$$

There are 2ℓ edges changing grant. The tree needs some query boundary on each, and one node has two boundaries. On the branch always missing a width-w window, each test can touch at most w+1 such edges. Until they are all touched, two opposite labels remain. These bounds already hold on static states.

Cover the alternating interval by the indicated number of windows, allowing overlap and at most one extra background site in any window. On a first positive membership test use binary search inside that window. Each desired prefix cut is available by shifting a window of the same size, since 2w≤m. A path staying ungranted must be either an isolated phase or the background run. The latter intersects the chosen window in at most one site. If w=2ℓ put the one extra site at −ℓ. Its very next phase is a minority site. An unpaid background path therefore cannot advance from there without enabling the waiting owner. If every window misses, accepting background cannot misclassify a stationary isolated minority. This proves safety by the path criterion. In particular the cost is Θ(log(ℓ+1)+ℓ/w). For w=1 the exact cost is ℓ, by testing the minority positions individually. For m=7 and k=2 the bounds give the explicit three-test construction with the matching decision lower bound checked separately.

## Compiling the value rule

[Native source generator](interlock/native_pair.py) implements P(a,x)=other(turn(a,x),x)=B(a,x)a. For a hot arm a, find two mutually silent raw readers with XOR profile u such that B(a,u)=1 and the parity they read separates this arm from every other hot position. Then P(a,P(u,x)) is that parity times a. Complement by XOR with a as needed and apply the hit once more. XOR the arm outputs to obtain the single candidate C(x). X adds P(C(x),P(x,y)), Y adds C(y) plus P(C(y),P(y,x)). The independent orientation-specific candidate functions are understood here. This is actual native grade feedback. No step index selects an actor. The signed right-product trace is an independently checked unrolled audit. Neither the evaluator nor the display establishes execution on a physical bearer.

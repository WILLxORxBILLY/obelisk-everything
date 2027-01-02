# How many contacts can be excluded without losing any endpoint?

[Exact checker](audit.py) · [Stored output](audit.log) · [The initial collision](../../REPORT-49.md)

**For the eight, any six specified pair contacts can be forbidden simultaneously. Every previously attainable ordered roster remains attainable, even with the exclusions in force during chronological undo.** The seven unordered slot pairs incident to a chosen recipient suffice to forbid a change there. Thus seven is the minimum number of pair types that can collectively certify that something on their list happened, if the only evidence is a changed ordered exit and the full positive contact menu was available.

The result applies to the actual binary grade service. There is no limit on the number of allowed intermediate contacts. The target is exact agreement on the ordered grades at specified boundaries, including the final boundary. Additional observations inside a replacement, timing, costs, a fixed physical permission graph, signed lifts and coherent actions on unknown inputs would change the question. The replacing word may depend on the actual start, desired action and exclusions. Existence alone rules out a claim of historical necessity.

## 1 · Exact minimax theorem

Take independent binary grades in n slots and a symmetric alternating bilinear comparison B. Every positive directed contact of distinct slots is available. A positive contact adds its actor grade to its recipient grade. Assume the opening comparison graph G is connected. No nonsingularity of its restriction to the roster is required.

One exclusion specifies either an unordered **slot pair** or an unordered **grade pair** at a contact. A list may mix the two kinds. Excluding a slot pair and separately excluding the corresponding grade pair uses two entries. Exclusion of a narrower event such as one directed occurrence costs at most one entry. We may require the inverse word to obey the same exclusions. This last requirement matters because a grade pair can change during a turn.

Fix an effective step from x to y, now writing x and y for slots. Its requested endpoint is the original roster with only y changed. For each other slot r put

$$
d_r=\operatorname{dist}_G(r,\{x,y\}),\qquad
c_r=2d_r+2+\mathbf{1}\{\operatorname{dist}_G(r,x)>d_r\}.
$$

Sort the costs as $c_{(1)}\le\cdots\le c_{(n-2)}$. Over all lists of k exclusions, maximize the minimum number of positive calls needed to reach the requested endpoint. The exact value, with or without the inverse requirement, is

| Number k | Worst minimum |
|---|---:|
| 0 | 1 |
| $1\le k\le n-2$ | $c_{(k)}$ |
| At least $n-1$ available exclusions | Impossible in the worst case |

In particular $c_{(k)}\le 2k+3$, since at least k other vertices have distance at most k from the adjacent pair. Equality holds for every k on the n-vertex path with x the end vertex and y its unique neighbour.

## 2 · Upper bound by disjoint alternatives

Consider a helper r. Take a shortest path from r to the set $\{x,y\}$, breaking ties toward x. Moving toward the set, have each successive *interior* vertex act into r, always writing the same slot r. This takes $d_r-1$ calls. The path has no chord, so each new actor is positive to its immediate predecessor and silent to every earlier summand of the current helper. All calls hit. Each interior vertex is left untouched. The prepared grade Z in r is the sum of the path grades except the endpoint. Only the last summand can compare positively with x or y.

Let X and Y be the current grades at x and y. In the following table use the temporary digits 0, 1, 2 for x, y, r, actor first. Substitute directly in the update rule.

| $B(X,Z), B(Y,Z)$ | Word | Final tuple |
|---|---|---|
| 1, 0 | 02 21 02 21 | $X,Y+X,Z$ |
| 1, 1 | 21 02 21 02 | $X,Y+X,Z$ |
| 0, 1 | 12 21 02 21 12 | $X,Y+X,Z$ |

All calls hit. Reverse the preparation. Neither x nor y participated in preparation, so every helper grade is restored. This is a replacement of length $c_r$.

**Why the alternatives are disjoint.** For a pair of slots use the set of its two positions. For a pair of grades use the union of the two coefficient supports in the original independent roster. Every contact in the route via r has r as the **unique farthest** vertex of its set, at distance $d_r$ from $\{x,y\}$. In preparation only r and nearer components occur. In the middle word every pair uses slot r and at least one operand contains Z, as the three rows show. This property survives each reversed hit because the union of the two coefficient supports is unchanged by adding one to the other. The direct edge has distance zero. Thus an exclusion can spoil at most one of these $n-1$ routes, counting the direct edge. Among the direct edge and the k cheapest helpers at least one route survives.

## 3 · Matching lower bound

Forbid the slot pair xy and all pairs joining x to the $k-1$ cheapest helpers. Let S be the remaining partners of x. Set $d=\min_{r\in S} d_r$. The k-th cost equals $2d+2$ if some nearest remaining partner has a shortest path to x, and $2d+3$ otherwise. Call these cases even and odd respectively.

The same distances and cases apply at the desired exit. Indeed changing Y to $Y+X$ only toggles edges from y to neighbours of x other than y. The graph outside $\{x,y\}$ is unchanged, as are the union of their external neighbourhoods and x's neighbourhood. These determine both the distance to the pair and the existence of a shortest path to x.

**Prefix bound.** Before the first hit involving x, connect slots that have already interacted. Every component of this interaction graph spans exactly its original grades and induces a connected subgraph in the initial comparison graph. For the induction, a positive hit joining two components implies some positive comparison between their original grades by bilinearity. A component of m vertices costs at least $m-1$ merging hits.

Let p be the number of preceding hits. The first partner $r\in S$ must lie in a component containing an initial neighbour of x, since X is unchanged. Hence $p\ge d-1$. If equality holds, a shortest path from x to r of length d uses the entire component, with x outside it. The path cannot pass through y, since then r would be closer to the pair. All p hits are spent on this component. In particular y is untouched. The odd case therefore requires $p\ge d$. The same bounds apply to the number q of hits after the last hit involving x, by chronological reversal from the requested exit.

**If x participates once**, it must act outwards, since writing x once would leave it changed. Immediately after this hit the coefficient of X on the non-x slots is a singleton at the partner r. At the required exit the coefficients of X and Y are identical on every non-x slot. The remaining operations there are invertible and act in the same way on the two coefficient rows, so the rows were equal immediately after the hit. Thus the Y coefficient had already become a singleton at r before the hit. This requires connecting y to r at cost at least d and erasing the Y coefficient at y at cost at least one additional nonmerging hit. At an erasure both operands contain Y, so they were already in the same interaction component. Consequently $p\ge d+1$, and the reversed argument gives $q\ge d+1$. This case costs at least $2d+3$.

**If x participates twice**, both hits must be outward. A lone incoming hit would change x, while two incoming hits could not send X to any other slot. If the two are consecutive, using the same partner cancels. With distinct partners the X coefficient just after both hits is supported at those two partners. As before the Y row is identical there, and so transferring Y away from y requires $p\ge d+1$ and symmetrically $q\ge d+1$.

If there is at least one intervening hit, the prefix and suffix bounds give $2d+3$ in the odd case. In the even case a word costing less than $2d+2$ would require $p=q=d-1$ and exactly one intervening hit. Both outer portions leave y untouched. Its sole change must therefore add exactly X to y. The only slot carrying X is x, by independence and its unchanged value. This contradicts the exclusion of xy.

**If x participates at least three times**, the prefix and suffix bounds suffice except possibly in the even case with exactly three consecutive hits involving x and $p=q=d-1$. Then y would never change. This finishes the lower bound for $1\le k\le n-2$. Finally, isolating y with $n-1$ exclusions makes its change impossible.

## 4 · Complete histories and the actual eight

An effective hit preserves independence and comparison components. It only changes links from its recipient to neighbours of its actor, and a removed edge is replaced by a two-edge path through the actor. Apply the theorem at each step of a history with the same fixed exclusions, recomputing the representation of the forbidden grade pairs in the current basis. Every designated boundary has exactly its original ordered grades. Any chronological inverse may follow. k fixed exclusions therefore cost at most $2k+3$ calls per original effective step for $1\le k\le n-2$. Silent attempts need no implementation when only ordered grade boundaries matter.

For a disconnected graph the same proof applies within each comparison component. In particular an isolated two-vertex component admits no third helper. For slot pairs, the minimum size of an exclusion list specific to a required nonidentity endpoint is the least $m-1$ among size-m components changed by that endpoint. Isolate a changed recipient there for sufficiency. Conversely, a smaller list preserves every needed step in every changed component. Ignore unchanged components throughout. The same minimum holds for mixed lists. This makes the bound a statement about what an endpoint can force, beyond any particular compiler.

For the original openings, all directed hits have the following exact minimax costs. The inspector in [audit.py](audit.py) identifies the appropriate row from the distances. It then independently computes distances in the ordered roster graph subject to the lower-bound slot bans.

| Opening | Directed hits | k=1 | k=2 | k=3 | k=4 | k=5 | k=6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| E | 24 | 4 | 4 | 5 | 5 | 6 | 7 |
| U ordinary | 32 | 4 | 4 | 4 | 4 | 5 | 5 |
| U twin | 8 | 4 | 4 | 4 | 4 | 6 | 6 |

**Report 49 with five simultaneous exclusions.** Write X,Y,Z for the opening grades at 0,1,2. Target the full ordered result of 01 then 12. Exclude slot pairs 01 and 12 and all three grade pairs $\{X,Y\},\{Y,Z\},\{X+Y,Z\}$. All are forbidden in either orientation. The following words hit at every step and still respect every exclusion under reverse execution.

| Bank | Preserve the terminal roster | Preserve the intermediate roster too |
|---|---|---|
| E | 15 51 05 51 52 15 52 | 04 41 04 41 32 13 32 13 |
| U | 32 13 31 03 32 31 13 | 05 51 05 51 32 13 32 13 |

Seven is exact for the endpoint by bidirectional search, even when the inverse need not respect the grade exclusions. The backwards search tests the forward predecessor, since a pre-contact grade exclusion need not survive inversion. Eight is exact with the middle boundary retained. Each part avoids its direct unordered slot pair, requiring at least four calls by the one-exclusion lower bound, whose adversary in that case forbids just the requested slot pair.

The table depends on the genuine comparison charts of the original eight. It cannot certify a physical route. In fact it explains why even exact agreement at *each declared boundary* can fail to certify the actor when other effective writes can intervene. [Origin 82](../../attachment/peer/Origin82.md) concerns making allowed edges live on a permission graph. Here we instead preserve the full ordered endpoint, including every nonparticipant, against joint exclusions of slot and grade contacts.

## 5 · A conditional signed extension

Assume a central sign with involution $-1$, a sign-blind comparison and associative representatives whose adjacent interchange has sign $(-1)^{B(X,Y)}$. Assume each occupied actor squares to $-1$. This persists under any positive contact by anticommutation. A forward call right-multiplies the recipient by the actor. An inverse call right-multiplies by the inverse actor. These are extra laws on a signed service. Exclusions still concern unsigned grades or slots.

**With both orientations at unit cost the exact bound is unchanged for a desired forward step.** A convenient recipe for a target $Y\mapsto YX$ is below. Let $p=d_r-1$ be the number of preparation calls. Use forward calls throughout preparation and also when unwinding it. In the middle triple word invert just the indicated call, counting from one.

| Pairings | Middle word | Even p | Odd p |
|---|---|---:|---:|
| 1, 0 | 02 21 02 21 | 3 | 4 |
| 1, 1 | 21 02 21 02 | 2 | 3 |
| 0, 1 | 12 21 02 21 12 | 3 | 4 |

Reduction by the three squares and the three pair commutation laws gives the middle output $(X,YX,(-1)^p Z)$ in all six cases. The checker independently evaluates the words on all eight initial sign assignments using the order X,Y,Z. Reversing the p preparation calls with forward actors instead of inverse actors adds exactly p minus signs to the helper, cancelling this sign. No other slot is affected by unwinding. The word is uniform over arbitrary correlated input signs, since the calculation is an identity in X,Y,Z. Its inverse implements the oppositely oriented target from its corresponding input, using the same exclusion safety. The lower bound follows by forgetting signs.

**Forward multiplication alone costs at most two additional calls per replaced forward step.** Repeat the designated positive call three times, which acts by the inverse since the actor has fourth power one and the pair stays positive. Both alternating grade pairs were already safe under the exclusions. This additive constant cannot be decreased uniformly. On three positions with slot pair 01 forbidden, the shortest forward-only lengths for a positive right multiplication are 6, 6 and 7 in the rows above, by exhaustive search of the three signed registers. Each exceeds the respective unsigned minimum by two. No claim of a universal extra cost of two on larger installations follows.

## Replay

Run **python3 -I -B audit.py** in this directory and compare with [audit.log](audit.log). The standard-library checker verifies the disjoint alternatives on all connected labelled tables through five vertices, the path extremizers through fifteen and every directed opening hit of both banks. It runs literal distance searches for each k on all labelled 01-rooted cases through five vertices, the path through six and both actual openings. It also verifies the six signed equations for all sign assignments and the exact three-register forward-only counts. The unbounded-size proof is the written one above.

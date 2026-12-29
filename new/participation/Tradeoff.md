# A sharp count of forced uses

[Interactive routes](index.html) · [Native two-target witness](FirstUse.obl) · [General elimination proof](Eliminate.lean) · [Checks](evidence/audit.json) · [Study](README.md)

This is a mathematical proof for arbitrary N. The implementation verifies finite instances independently. The general lower bound below has not been formalized in Lean. The unit of length is a single retained positive production in the existing [ordered trace model](../active-existence/sources/WhatIsCounted.lean). No minimization principle or deadline is assumed. Unpriced profile expressions, extra starting items and other execution laws would be different questions.

## Statement

For each N ≥ 1 there is a finite dictionary with a fresh item Q of profile q and N requested new profiles. For any prescribed subset of D of these targets, consider histories in which exactly this subset is first produced with an operand of row q. The minimum number L of positive acts after Q was made is

    L = 2N − D.

In particular, using no operand with this row costs 2N acts. Avoiding just the *item* Q costs N+1. Using Q directly can cost N. Requiring L ≤ N+k would force at least N−k direct first productions. When k is between 0 and N, any subset of N−k target indices can be the direct ones. The bound cannot pick those indices or the action order. Counts concern first productions of the specified targets. Irrelevant extra uses of q cannot improve the minimum.

## Geometry

Take m=N for even N and m=N+1 for odd N. Use independent binary coordinates a,b,t₁,…,tₘ with zero diagonal and the symmetric dictionary

    B(a,b) = B(a,tᵢ) = 1
    B(b,tᵢ) = 0
    B(tᵢ,tⱼ) = 1  for i ≠ j.

No other inputs are present. If αa + βb + Σγᵢtᵢ is silent to the basis, pairing with b gives α=0. Pairing with a gives β=G where G=Σγᵢ. Pairing with each tᵢ gives γᵢ=G. Since m is even, G=mG=0 in the binary field. The dictionary is therefore nondegenerate. Coordinates and comparison rows agree on equality.

The only act so far is (a,b), making Q with q=a+b. The N requested profiles are yᵢ=q+tᵢ for 1 ≤ i ≤ N. They are independent by their t-coordinates and distinct from all initial rows. The possible extra seed for odd N has no requested target.

## Construction

Directly produce yᵢ from q and tᵢ. Both compare positively since B(q,tᵢ)=1. For every index outside the prescribed subset, first produce a+tᵢ and then combine that result with b. Both steps are positive. All intermediates differ from q and from the requested rows. This realizes 2N−D. For avoiding only Q, first produce the reversed name (b,a) and use its row q for all N targets, costing N+1.

## Why sharing cannot beat the count

Consider any successful sequence, with arbitrary sharing, extra acts, ordering and repeated names allowed. For each of the N−D targets first made without q, draw a single undirected edge between the two operand **rows** of that first production. The edge labelled i joins two rows whose sum is yᵢ. The vertices are only rows incident to these edges. Neither q nor zero can be such a vertex.

**The graph is a forest.** The sum of the edge labels around any cycle would vanish because every vertex appears twice. Different edges have different labels and the yᵢ are independent. The same argument excludes parallel edges. A loop would have zero label.

Call a vertex free for this counting argument if it is a starting seed or one of the N demanded rows. The cost of each demanded row is already counted once. Every other vertex is an additional distinct row that must have been produced.

**Each component contains at most one free vertex.** On a path the sum of the labels is the sum of its endpoints. Modulo the span of the yᵢ, the free vertices fall into distinct groups. The two singletons a and b remain independent, all requested tᵢ have class q, and all requested yᵢ have class zero. A spare tₘ for odd N has a separate class. Only two cases require a check.

1. Between tᵢ and tⱼ the path labels must be exactly i and j, because tᵢ+tⱼ=yᵢ+yⱼ and labels are independent. The intermediate vertex would be either q, which the graph excludes, or q+tᵢ+tⱼ. The latter is silent to tᵢ since B(tᵢ,q)=B(tᵢ,tⱼ)=1. That edge cannot be a positive production.
2. Between yᵢ and yⱼ the labels must again be exactly i and j. One order gives the forbidden zero intermediate. The other gives yᵢ+yⱼ. In that case the first production of yⱼ used yᵢ, while the first production of yᵢ used yⱼ. The ordered trace rules this out.

A tree with e edges has e+1 vertices. At most one is free, so the tree requires at least e distinct additional products. Summing over the forest forces at least N−D additional acts, beyond the N first target productions. This proves L ≥ 2N−D.

If the original item Q is avoided and D is positive, at least one act must introduce a different name of row q before its first direct use. That act produces no target. Hence the cost is at least N+1. With D=0 the cost is at least 2N ≥ N+1. The reversed construction attains the bound.

## Independent finite check

[The search](audit.py) starts from the seed rows and q. It considers every available unordered positive pair and tracks which targets were first reached using q. At this level a repeated row adds no new possible operand row. Dropping that step preserves the direct subset and cannot increase the length. The search therefore retains only steps adding new rows. It tests all 30 subsets for N=1,2,3,4, including odd N with the extra seed. The exact minima are in [audit.json](evidence/audit.json). The interactive controls display the explicit upper-bound constructions at N=2,4,6,8.

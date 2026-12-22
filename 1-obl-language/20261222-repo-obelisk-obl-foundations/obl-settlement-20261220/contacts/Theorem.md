# Exactly what a guarded crossing must remember

This settles the block shortcut left open at the end of [What execution forces into memory](../../forced-29078/Read.md). It is a written proof under a specific law, independently reviewed in this pass. The census checks the conclusion directly through seven positions. It is separate from the Lean results elsewhere in this report.

## The result for every length

Give n ordered formal basis vectors an arbitrary alternating binary pairing B. It may have a radical. An adjacent request returns zero and changes nothing for a silent pair. Otherwise it returns one and replaces (x,y) by (x+y,x). Two more requests there restore it. The operation is positive-guarded F19. The original physical vectors may be dependent, since every future comparison factors through this table of pairings. With refusal as a self-loop, equal languages of all-success words imply equal replies on arbitrary words. Split at the first refusal, ignore its unchanged step and continue.

Start with singleton intervals. Merge neighboring intervals whenever the rectangle between their spans contains a one. Repeat until no merge remains. **Two preparations have identical replies for every finite request word exactly when their final cuts and all within-block tables agree.** All remote, nonneighboring rectangles can be erased simultaneously. Neighboring rectangles across a final cut must be zero.

The proof has three parts.

1. [Endpoint theorem and induction](../foundations/EndpointSpan.md) and [second derivation](../inquiry/tree.md). A frame is solid when every adjacent comparison is one. Among reachable solid frames whose first vector satisfies an anchored linear test, the last vectors span the whole formal space. The key invariant H has diagonal one, B strictly above it and zeros below. Every legal rotation preserves this triangular recipe. A unique allowed first vector would force the suffix into one of two H-dual descriptions. This rigidity descends recursively to a path. The path rotates to stars whose possible first edges form a cycle. A nonzero binary linear functional cuts that cycle an even positive number of times, contradicting uniqueness. With two different first vectors the two suffix hyperplanes H(−,x)=0 differ and together span. This last observation shortens the final induction. Only the start and finish require solidity and the anchor.
2. [Merge and classification](../foundations/AdjacentQuotient.md). Any two already-solid children with a nonzero cross pairing can expose an incident positive pair at their shared boundary by the spanning theorem applied at opposite ends. They become one solid block. Test all products of exposed endpoint bases to force every retained rectangle in any rival giving the same replies. Conversely no internal change can activate a final boundary. Induction on a merge tree plus refinement against every stable partition proves both uniqueness and minimality.
3. [Finite census](census.cpp) and [output](census.txt). Starting from a single class, split by immediate replies and successor classes until stable. At every size compare both partitions in both directions, with exact checks even on hash collision. The second calculation uses only the greedy block rule. At seven sites this includes all 2,097,152 tables. Successive counts agree at 1,771,437. Eight and above below are recurrence values.

This result depends on named positions, unrestricted finite sequences of these requests, and the chosen answers. Extra external readings, a restricted policy, a deadline, or silent swapping change the question.

## Costs and the number of states

For a composition a₁+⋯+aᵣ=n put D(a)=Σ aᵢaⱼ over i+1<j. Let fₘ be the number of m-slot tables ending in one block, with f₁=1. The number of distinct future classes of this shape is ∏ fₐᵢ, each containing exactly 2ᴰ tables. Neighboring rectangles are zero, remote rectangles arbitrary, internal choices independent. Thus

    2^(n(n−1)/2) = Σ_compositions (∏ f[aᵢ]) 2^D(a)
    N(n)         = Σ_compositions (∏ f[aᵢ]).

Subtract the terms with at least two parts from the first sum to compute fₙ. In the earlier linear description W(s) of future tests, its annihilator consists of precisely the remote changes. Its rank is n(n−1)/2−D, a dimension at one preparation. Global fixed-width state names require ⌈log₂ N(n)⌉ bits. [Recurrence program](count.py)

| Slots | Single-block tables | Distinct futures |
|---|---:|---:|
| 3 | 4 | 7 |
| 4 | 37 | 50 |
| 5 | 686 | 788 |
| 6 | 24,656 | 26,282 |
| 7 | 1,717,880 | 1,771,437 |
| 8 | 233,668,871 | 237,243,586 |
| 9 | 62,453,998,406 | 62,930,459,236 |
| 10 | 32,959,753,665,332 | 33,085,864,561,012 |

**Constructive online decoder.** Given only n and the reply port, start from known singleton charts. For two neighboring known blocks, plan endpoint bases offline using their internal charts. A finite breadth-first search over invertible frames stops when each exposed set has full rank. Test their Cartesian product and restore after every test. Change basis to recover the original rectangle. Merge on a nonzero answer rectangle and restart. Stop after a pass with no merge. At most n passes, each with at most Σ aᵢaᵢ₊₁ ≤ n²/2 boundary tests. This counts probes at the seam. Travel costs extra. A simple path on k positions uses fewer than 2^(k²) frames and undoing each success takes two moves. [Executable decoder](decoder.py) and [results](decoder.json). Tested all 33,867 inputs through six slots and 100 sampled tables each at seven and eight. Each run returned the exact record and restored the entire starting basis. Maximum costs observed at six, seven and eight were 233, 339 and 587 respectively. This is a termination and sufficiency construction. It makes no optimal-depth claim.

## A sharp criterion for an unknown chord

Suppose the entire initial adjacent list is supplied, and all remaining entries are free. A receiver must report one original chord on every preparation matching that list. **Finite contact suffices exactly when there is at most one silent adjacency between its endpoints.** Two silences permit a counterpair. Pick two as cuts into three consecutive blocks, set all other nonadjacent entries to zero except the requested chord, and vary it. Neither chosen boundary can ever fire. This works with arbitrary specified adjacent readings outside the interval.

For sufficiency there is a direct restoring algorithm independent of the block theorem. Use induction on distance. At distance one the answer is supplied. At greater distance at least one outer edge is active. Reflect if needed and write the interval A,B,C,…,Z with the first link active. Cross once to place A at the second site, ask its comparison with C and restore that comparison by two repeats on success. If the shortened list now has at most one silence, recurse there and restore the first pair. Otherwise A–C was zero and there is another silence farther along. The original B–C was therefore one. Cross again to put A+B at the second site. It pairs positively with C. Recurse on that shorter list, restore the first pair, and XOR the answer with the recursively recovered original B–Z. In a reflected orientation use two requests for each forward rotation. Each recursive call restores its actual input frame, with the loose cost bound R(1)=0 and R(d)≤2R(d−1)+9. [Algorithm](pooled.py) and [exhaustive checks of qualifying endpoint preparations through six slots](pooled.json).

In the five-slot trial, exactly eight of the sixteen initial adjacent lists work uniformly for chord 0–3. The exact minimum adaptive depths are 7 for masks 3 and 11, 5 for 6 and 14, and 4 for 5, 7, 13 and 15. These depths allow a final answer without restoration. Bit i of the mask is the reading at i,i+1. [Full search](../inquiry/full.json). With a restricted candidate set, a tree can succeed even in a class that fails this criterion. This is why the domain of a proof must travel with it.


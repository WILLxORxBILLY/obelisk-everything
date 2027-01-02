# The eighth-turn frequency cannot be improved at optimal movement

On the [historical joint-budget problem](../discovery-exact/THEOREM.md) the minimum long-run expected frequency of exactly eight turns at the exact mean is **7.648065145264912 per million warm trials**. It is also the maximum at that mean. In fact the entire limiting one-trial turn distribution is fixed.

[Exact rational bins](evidence/law.json) · [Equality search](tails.cpp) · [Scaled count bounds](evidence/tails.out) · [Stationary projection](count.py)

## Lift equality to a counting theorem

Use the exact price vector, common-path split and support-unit normalization of the [movement proof](../discovery-exact/CUT.md). Every reachable positive-probability component of a price-tight decision must attain equality in the lower comparison used for that option. This includes the free-observation relaxation whenever its price equals the paid one. A player that ignores answers can be simulated after revealing them. Each support has the same number of sign extensions. At an independent hit the two signs have equal conditional weight. Both are compared to the same continuation bound, so even different optimal choices on the signs preserve the resulting count bounds.

For each free state, carry one lower and upper count per possible remaining turn length. Begin with one unit at shortest parking distance on a known object. Bias spread below one forces this distance. At an informative observation add the bounds for disjoint membership branches. When exhausted, shift each minimizing successor's bins one position and take componentwise extrema over **all** exact equality moves. These moves decrease the total price strictly. No turn cutoff enters this recurrence. Prefix groups likewise shift by the number of moves already paid. Finally take extrema over all viable price-tight prefix options, including deferred readings. Extremal counts for distinct bins need not be jointly attainable for this sandwich to hold.

The output columns are entry type, number of options, covered mass, turn length, lower and upper counts, then the intersection and union of possible support masks (support zero on the right). The one incomplete type, 387, lists only the free part of mass 246. Its limiting occupation is zero by the [forced-exit theorem](../discovery-exact/GLOBAL.md). On every other type all 270 units are covered. Across 52,690 states there are 1,000 tied movement states. **Every recurrent count interval is a singleton** even when the identities are ambiguous. At 759 the eighth bin contains two support units. At 2936 it contains one. Elsewhere it is empty. No recurrent tight choice has any longer path.

## Project to the stream

The exact stationary vector π is unique on the 88 recurrent types. For any controller attaining the optimal mean, decisions with positive price slack have vanishing expected frequency by finiteness and telescoping. Every limiting expected occupation measure therefore uses tight decisions and the same π. For each t, multiply the forced row counts by π and divide by 270. The [paid witness](../discovery-exact/evidence/plan.txt) attains the whole vector. In particular

    P(T = 8) = (2π[759] + π[2936]) / 270.

This also gives the frequency of reaching the eighth turn, since the limiting frequency of later turns is zero. The reciprocal is about 130,752 trials per event. It is not a deterministic waiting time.

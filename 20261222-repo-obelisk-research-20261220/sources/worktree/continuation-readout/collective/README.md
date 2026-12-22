# How hard is it to erase a collective distinction?

[Lean](Collective.lean) · [Kernel log](lean.log) · [Independent graph search](check.py) · [Results](check.log)

## Scope

One unit of work is one legal ordered contact a→b. Its only condition is adjacency. It toggles b's links to the other neighbors of a. No rule limits the next choice. Slots continue through a move and the comparison table is the record. We allow arbitrary relabelings when interpreting the invariant readout. There is no update of an extra log. The proofs count sequential exchanges. They give no physical time, heat or parallel depth bound.

Three questions differ. Reset asks how far a table is from a specified blank. Confusion asks when two originally distinguishable states can yield the same present record under unknown intervening moves. Fundamental time direction asks whether any state distinction must advance. The first two costs can be arbitrarily large. The third has a negative answer. An immediately repeated contact still erases the last change for cost one.

## A family with an exact threshold (Lean)

Start with all m = 2n+1 participants mutually linked. Denote one by h for the construction only. Have h act on i distinct others, 0 ≤ i ≤ n. No label or permanent exceptional status enters the law. These are possible paths. No claim that the system must choose one.

The table Cᵢ has a universal h and two cliques of sizes i and 2n−i with no links between them. A further contact by h moves its recipient from one clique to the other. The proof variables designating the sides never enter the state. Both the upper bound and the lower bound permit all directed positive contacts.

**Dependence.** Away from h, a missing link equals disagreement of side membership. For any three distinct positions each missing-link bit equals the disagreement of the other two. There is no assumption of independent copies. In the actual run take the first two recipients and an unselected third position. At levels 0, 1, 2 the three link answers progress through 111, 001, 100 in the order ab, ac, bc. Each link follows from the pair and from neither alone by Obelisk.recovery_iff_constant_on_fibres (interlocked). More generally the h-sweeps can realize every subset. Thus every peripheral triple admits this same test. The links overlap in one connected table. This does not say that all forms of mutual dependence give protection.

For two different positive levels any given pair of named positions can be linked or unlinked at either level after relabeling. By Obelisk.recovery_iff_constant_on_fibres a single named comparison cannot uniformly identify the level over those alternatives. The readout below uses only the unlabeled structure.

**Lower bound.** Write C(G,k) if deleting at most k positions would leave a clique. This is a predicate, never an operation of the dynamics. Equivalently k positions can touch every missing link. A move changes only links incident to its recipient, so a cover before the move plus that recipient is a cover after it, and conversely (both). On Cᵢ the smaller side covers every missing link. Pair its i members with distinct members on the other side. The resulting i disjoint missing links require at least i positions in any cover (cost). Thus

    D(G) = min {k : C(G,k)} = m − maximum clique size
    D(Cᵢ) = i
    |D(G') − D(G)| ≤ 1 per contact.

Consequently the distance from Cᵢ to Cⱼ on the nested family is exactly j−i for i ≤ j, achieved by the indicated contacts in either direction (segments, exactDistance, exactReturn). This also holds between the corresponding unlabeled shapes. In particular one can write n units and undo them for exactly n.

**Loss of information.** Allow up to r arbitrary moves from Cᵢ and up to s from Cⱼ. Include zero moves. The complete record recovers which alternative occurred exactly when

    i + r + s < j.

By Obelisk.recovery_iff_constant_on_fibres, when the inequality holds the single invariant predicate C(G,i+r) separates all possibilities, including renamed ones. If it fails, both can reach the identical named table at level min(j,i+r) on the path. Even full access fails (robust, fullRead, meetAt). Thus the sharp equal-budget collision radius is ⌈(j−i)/2⌉. A common known reversible word is injective. The collision concerns unknown, possibly different intervening contacts. The carried distinction is a structural alternative, not the name of the first participant or the whole history.

## All accessible records (written proof)

For every state reachable from the complete table on m ≥ 2 positions, D is the exact distance to the complete table. Introduce an auxiliary tree for the proof, initially a star with m edges. Its edges stand for participants. Two participants compare positively when their edges share a vertex. There are no additional physical participants.

If a = uv and b = vw, slide b to uw. The graph stays a tree since removing b disconnects w's component and adding uw reconnects it. The contact a,b survives, all contacts of b at v except a disappear, and b gains all contacts at u except a. Its contacts at w persist. This is exactly the given update. Thus every reachable table has such a representation.

Every pairwise incident family of at least two tree edges has a common endpoint. Otherwise a third edge meeting two incident edges away from their common vertex closes a triangle. Hence maximum clique size equals maximum tree degree d. Choose a maximum-degree center. While an edge is not incident to it, there is a two-edge path starting there. Slide its second edge onto the center using the first. Degree increases by one at every step. Exactly m−d steps suffice, matching the lower bound. Maximum reset cost is m−2, attained by a path. A path is accessible since the same flattening construction can be reversed, with the star giving the complete table for any edge labeling.

This gives a more general information result. Along any shortest route to blank, each step lowers D by one. Two levels on that route have the same sharp confusion criterion by the preceding cover argument and Obelisk.recovery_iff_constant_on_fibres. The Lean proof treats the explicit family, and this extension is a written proof.

## A directional imbalance without a prohibition (written proof)

At a table with D = k, let d = m−k. Suppose d ≥ k+3. The maximum tree center is unique, as any other vertex has degree at most k+1. An exchange moves one tree incidence from the common vertex to the actor's other endpoint. Hence:

* Exactly d(d−1) ordered moves increase D. They are precisely the ordered pairs incident to the center. Its degree drops by one and every other degree is then at most k+2 ≤ d−1.
* At most k moves decrease D. Each must add an incidence to the center. Each off-center edge at distance two contributes exactly one such move, using the unique edge towards the center. For k positive there is at least one.
* Every other legal move keeps D unchanged.

For example m = 3001 and k = 1000 give 4,002,000 moves away from blank and at most 1,000 towards it. Counts are over ordered contacts. They need not be distinct unmarked outcomes or equally likely.

A counting consequence uses no stochastic law. Among all length-t legal ordered words from the complete table with 2t+1 ≤ m, the fraction increasing D at every step is at least

    ∏ over k = 0,…,t−1 of (m−k)(m−k−1) / [m(m−1)]
    ≥ 1 − t(t−1)/(m−1).

The numerator counts strictly increasing words by successive branching. Each possible prefix has at most m(m−1) legal extensions. Each factor is at least 1−2k/(m−1), giving the bound. Thus for t = o(√m) almost every such word by count increases the record's reset cost throughout. The boundary is the complete configuration. This does not supply a physical sampling law, and these histories have equally many reversed words ending there.

## Why this cannot select the direction of time

The inverse of a→b is the same contact. The link enabling it survives. Reverse the contacts in any trajectory to obtain a legal trajectory of equal length (reverse). For any state readout in any antisymmetric order that advances along every legal walk, applying that claim in both directions forces equal values (noArrow). This includes the full collection of recoverable facts ordered by inclusion. A table can exhibit a steep imbalance in possible next moves while admitting the exact reverse history. Specifying that the complete table is a beginning, rather than an endpoint or an interior state, supplies temporal information.

Run bash replay.sh here under Lean 4.36.0. The independent breadth-first search uses comparison tables directly, with no tree encoding. It checks every reachable named table and every directed positive contact for m = 2 through 7, including the cost formula, directional counts in their stated range, reversal and maximum distance. No claim of a general physical law or literature priority.

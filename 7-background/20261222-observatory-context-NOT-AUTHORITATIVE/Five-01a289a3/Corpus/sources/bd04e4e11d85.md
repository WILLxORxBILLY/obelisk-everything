# Recovering neighbors from an unordered collection of exchanges

The model uses the alternating binary comparison B from the eight-position seed. Integers are masks of formal sums of its eight independent initial charges. The distinction between exact charge equality and equality of comparison profiles matters here.

## What mutual deletion says

In the old omission test, link an occurrence to the first contacts that fail when it is omitted, traversing the word in either direction. Require the other occurrence to point back as well. [Lean](Adjacency.lean) finds zero reciprocal pairs on the 24-exchange comparison lap and four on the 40-exchange mixed lap. In particular the indispensable event at position 22 has no reciprocal partner under this test. These results concern the first failure within one comparison lap. Deletion presupposes a listing and fails as a reconstruction of its neighbors.

## An order-free observation

Take the complete 72-exchange charge return of [Support](Support.md). Represent an exchange by its acting charge x and the unordered pair of target charges {y,x+y}. Drop position names, traversal and which target value came first. Sort the records by x. The 72 actors are distinct. Each of the two target values occurs as an actor somewhere.

Grant the forward triangle compatibility law as a static constraint. A candidate link x→y here connects two exchange records by a common charge. It does not denote the original exchange of two carriers. For consecutive links x→y and y→z, the second exchange would have target values y+z and z. The joint requires B(x,y+z)=1. Since B(x,y)=1, this is exactly B(x,z)=0. Exactly one of the second event's two target values satisfies this equation. This is a deduction within the triangle model.

Keep a candidate only if some remaining link supports it at each end. Apply that same condition to the resulting set. The sizes are 144, 132, 120, 108, 96, 84, 72, 72. Every closed solution survives each deletion by induction. The fixed set is precisely one 72-cycle, checked against the held-out listing only after reconstruction. Any nonempty closed solution in it must contain the entire cycle. Iteration is a way to solve simultaneous equations, with no physical clock implied. The test asks for support on both sides. It does not require reciprocal deletion.

## Removing the actor marks too

Replace each record by the sorted triple of its charges and sort all triples. Require a single cycle using each supplied triple once and each of the 72 charges as actor once. The latter assumption is explicit. Fix the smallest triple as a rotation convention. Try all six ordered actor and next-actor choices for it. For each following actor y, try every unused triple containing y. The preceding x forces the outgoing z by B(x,z)=0. Reject repeated actors. Check both closure conditions at the end. This exhausts the permitted cycles because every extension is present among those choices.

The [independent enumerator](roles.cpp) visited 395,680,300 search nodes and found two solutions. [Verification](verify-roles.sh) compares the resulting triple lists to the original and its reverse. Their undirected neighbors coincide. This is a computational check outside Lean. Multiple components or repeated actor charges are outside its claim.

## Two losses of information

* An individual record observed via comparisons to every basis charge can coincide with another yet have a different next record profile. See zero-based indices 3 and 39. Extension to all linear probes follows by bilinearity. Exact equality in the reconstruction uses additional information.
* The 72 actor values admit 228 distinct positive triples {x,y,x+y}. In [the alternative construction](alternate_deck.py), cut the original cyclic actor listing after zero-based positions 2, 21, 38 and 57. Reattach those ends to positions 39, 58, 3 and 22 respectively. Both arrangements use each actor once, use each target input once, have 72 distinct triples, and satisfy the triangle equations. They share 68 triples. The common record {3,4,7} has different neighbors on the 7 side. One uses {7,8,15} and the other {7,241,246}. This compares abstract charge arrangements. It does not show that both can be realized with the same eight initial participants.

Both collisions and the exact two-case repair criteria are proved directly with Obelisk.recovery_iff_constant_on_fibres in [Adjacency.lean](Adjacency.lean). For the inventory pair, membership of {7,8,15} suffices. No global one-bit bound follows.

Run bash verify-adjacency.sh for the Lean checks and bash verify-roles.sh for the exhaustive actor-free search. The next question is whether native simultaneous charge availability in the specified eight-position preparation forces the exchange collection. The inventory comparison alone leaves it open.

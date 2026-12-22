# Must something bear a distinction?

[Rotatable vector diagram](index.html) · [General proofs](Bearer.lean) · [Nine-point model](Rook.lean) · [Replay log](check.log)

Take a symmetric Boolean comparison B with silent diagonal, as in [the original question](../../otherness/OTHERNESS.md). A positive pair x,y disagrees at both endpoints. For each t the statement “exactly one of x,t and y,t compares positively” has a determined truth value. Lean writes the comparison of two Booleans as ^^. It gives no operation on participants. Call an existing z a bearer when its answer at every t equals this truth value. Two bearers would agree everywhere, even if they are distinct participants.

## The Shared Edge Theorem

A bearer z of a positive pair sees both x and y by substitution at the endpoints. Suppose t sees x alone among x,y. Then z must see t. The edge x,z now has both y and t as common neighbors. If t has a different profile from y these are different common-neighbor profiles. The other orientation gives the same conclusion for y,z. [overlap and impossible](Bearer.lean#L103) use neither a size bound nor a construction of new positions.

## The Isolated Bearer Theorem

Assume each positive edge has at most one common-neighbor profile. In any triangle x,y,z, z bears the disagreement of x,y iff no profile outside those three touches the triangle. An outside profile cannot touch two corners by uniqueness. Touching one contradicts the bearer equation. Conversely the equation holds at the three corners, at their duplicates, and at every outside profile answering 000. [boundary](Bearer.lean#L162)

## The Nine Points Theorem

On a three-by-three grid, different cells compare positively when they share a row or column. Each positive pair has a unique common neighbor and an outside witness. All profiles differ. No positive pair has a bearer. In the diagram x,y,z are the first row and t is directly below x. [grid and third](Rook.lean) check all pairs. The two-point relation already refutes bare necessity. The grid rules out the proposed strengthening by unique triangles and visibility.

## The Finite Agreement Theorem

There is one fixed relation with positive pairs, distinct rows, outside witnesses for every positive pair, and K(K(B)) = B in the [earlier sense](../README.md). For every pair and every finite list of positions, some existing participant matches the disagreement there. No participant matches it everywhere, for any pair. [counter](Bearer.lean#L75)

Use all finite trees with ordered child lists. Two trees compare positively if one is a direct child of the other. For any finite list L and any prescribed answers on L, consider the tree with children consisting of the tree whose children are L, followed by the positive entries of L. The first child is larger than every member of L. This prevents accidental reverse incidence and gives a fresh tree answering exactly as prescribed. This construction specifies a static countermodel. It adds no production rule to bare otherness.

For any candidate z, choose an existing t positive to x,y,z. Then x,y agree at t while z answers yes. Richness itself defeats every candidate. The distinction between ∀ finite L ∃ z and ∃ z ∀ t is essential.

## The Escape Theorem

In any relation where a pair has matches on every finite list but no bearer, a match on any specified finite list can avoid any finite collection of profiles. Add one failed coordinate for each proposed profile and apply finite agreement. Hence if finitely many profiles exhaust the relation, finite agreement suffices even with infinitely many duplicate participants. [escape](Bearer.lean#L135)

The invariant here is the pattern of disagreements indexed by existing positions. Its presence as a row remains an additional property. A useful next test is whether every visible positive pair can lie in many triangles while every candidate triangle has a point touching exactly one corner, even when four mutually positive participants are forbidden.

Run `sh replay.sh` in this folder. The script compares the local Recovery and Outside sources to their originals and checks all four modules with Lean 4.36.0, one job, warnings as errors. No Lake build.

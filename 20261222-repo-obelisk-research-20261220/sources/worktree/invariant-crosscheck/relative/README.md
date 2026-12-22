# Does otherness determine two sides?

[Rotate the five examples](index.html) · [General proofs](Relative.lean) · [Symmetries and the earlier result](Bridge.lean) · [Lean log](check.log)

Start from [the original relation](../../otherness/OTHERNESS.md). D is symmetric, nothing is other than itself, and at least one comparison is positive. Work component by component. No connectivity of the whole universe is presumed. An isolated position has one class and no positive encounter.

## The Three Strangers Theorem

On three mutually positive positions, every permutation preserves D. Any equivalence invariant under these permutations is either equality or universal. If two different positions belong together, swap one of them with the third to put all three together. Hence even the unordered division into two nonempty classes cannot be forced universally. No condition on which lines a division must separate is needed. See [noSplit](Bridge.lean).

## The Common Neighbor Theorem

For any two positions say that they are linked if they have a common positive neighbor. Write x ~ y when x=y or a finite chain of links joins them. This is a predicate on the original positions. It asserts neither physical identification nor the performance of successive comparisons. No coloring, marked edge, bit or path parity occurs in its definition. [rename](Bridge.lean) shows every relation-preserving map preserves these chains. Applying the inverse gives invariance under relabeling.

In a connected component containing an edge there are exactly one or two classes. To prove the bound, take any positive x,y as temporary variables. Every neighbor of x shares x with y. Every neighbor of y shares y with x. More generally, neighbors of linked positions are themselves joined by a chain through the common neighbor. Thus neighbors of any member of the class of x belong to the class of y and conversely. Their union is closed under all positive contacts, so exhausts the component. If the two classes meet, they coincide. If separate, every positive line joins opposite classes. Any edge gives the same unordered classes. See [cover and collapse](Relative.lean) and [dichotomy](Bridge.lean).

A chain of shared neighbors expands to a walk of even length. Pairing steps gives the converse. The classes coincide exactly when some closed walk has odd length. These [even and odd theorems](Relative.lean) derive the test after the bound. This is the graph bipartiteness criterion. No evolution is implied by a walk. A pentagon collapses even though it has no triangle.

## The Common Information Theorem

Why consider those chains? They characterize exactly what can be recovered separately from either end. Take every ordered incidence (x,y) with D(x,y), including both orders. Let H be any function on incidences with arbitrary answer type. Let L and R be the first and second position. Let C be the class of the first position, expressed as a predicate. Then

    Recover(L,H) and Recover(R,H)  iff  Recover(C,H).

[universal](Relative.lean) applies [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7) to all three readings. Holding one endpoint fixed makes the answer constant. Along a shared neighbor x–w–y, the incidences (x,w) and (y,w) therefore agree. Equality carries along all such chains. Conversely a class can be determined from the second endpoint since its neighbors are in a single class. This statement requires no connectedness, and no prescribed H. Recoverability is a test of logical dependence, not a duty to record anything.

On one connected component [extremes and finest](Relative.lean) show that any such nonconstant H has exactly two values and recovers C under the same fibre theorem. The partition is unique for this question even when the answer type is unlimited. The relation does not compel this question to be asked.

## The Reversal Theorem

If H must also be unchanged when endpoints exchange, then H is constant on the component. See [anonymous](Relative.lean). A position can have a class, and two positions can be in the same class or different classes. Neither observation names a preferred side. An unordered encounter does not carry a nonconstant side value recoverable from either end alone.

## The Triangle Reversal Theorem

[bridge](Bridge.lean) combines the current proof with [the previous orientation theorem](../orientation/README.md). Any triangle collapses the shared-neighbor classes. If its third vertex also bears the disagreement of the other two, this same triangle makes every original pair's disagreement recoverable from its crossing record by Obelisk.recovery_iff_constant_on_fibres. In the first question only one endpoint is supplied. In the second a whole indexed pattern of lines is supplied. The second conclusion does not follow for an arbitrary triangle.

A cube exhibits two classes. Adding a face diagonal merges them. A square with a new apex touching every corner exhibits both triangle conclusions. The apex sees all four corners and is silent at itself, precisely the disagreement of any two adjacent base corners.

Run `sh replay.sh` under Lean 4.36.0. It checks copied sources against their originals, including read-only v7 Recovery, and checks seven files with one job and warnings as errors. Run `node test.cjs` for the class counts and numeric coordinates in five examples. This tests the vector diagram logic in a simulated document, not browser rendering.

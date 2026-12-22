# Round 3 check: the name and reference for the sweep construction

No numbers in this round. The checks are (i) the algebra of the claimed identity and (ii) the citation, read against the linked PDF (fetched 2026-10-22 from the TU Darmstadt URL in the paste; not committed, it is Keimel's paper).

## (i) The identity ↑_C S = S + C

With the preorder x ≤_C y iff y − x ∈ C (C a convex cone containing 0): y ∈ ↑_C S iff some x ∈ S has y − x ∈ C iff y ∈ S + C. Tautological from the definition, so correct. "Smallest set U ⊇ S with U + C = U": (S + C) + C = S + (C + C) = S + C because C + C = C for a convex cone with 0; and any U ⊇ S with U + C = U contains S + C. Correct.

The repo's sweep is M(p) = ([A, p] + C) ∩ Σ (evidence file §4.4), so in this language M(p) is the C-upward closure (saturation) of the segment [A, p], cut to the slab.

## (ii) Keimel 2008, as read

- p. 3, §2 Preliminaries: "↑A =_def {x ∈ P | x ≥ a for some a ∈ A}" and "Upper sets will also be called saturated and ↑A will be called the saturation of A." **Supports** the paste's terminology claim.
- p. 6, §3: "We will frequently use the simple observation that, in an ordered cone C, for every convex subset A, the lower set ↓A and the upper set or saturation ↑A are also convex." **Supports** "§3 records that it preserves convexity".
- p. 4–5, Definition 3.1: a cone is "a commutative monoid C together with a scalar multiplication by nonnegative real numbers"; an ordered cone carries any partial order compatible with addition and scalar multiplication. **The order is not the cone-induced order x ≤_C y iff y − x ∈ C on a vector space, and the identity ↑S = S + C appears nowhere in the paper.** The paste composes it from the Wikipedia definition of upper closure (which has no cones or Minkowski sums) and its own one-line observation.

So the reference supports the words "saturation" and "saturation of a convex set is convex" in an abstract ordered-cone setting; it does not supply the vector-space identity, which is standard elsewhere (ordered vector spaces with a positive cone) but was not asked for and is not cited by the paste.

## What this buys the record (owner's observation)

Heredity of the sweep (evidence §4.4, "hereditary (C is a convex cone)"; RESULTS item 2 of #10 proves it by an explicit convex-combination calculation) has a two-line proof in this language: if q ∈ M(p) then A, q ∈ ↑_C[A, p]; ↑_C[A, p] is convex (Keimel p. 6, or directly: sum of two convex sets), so [A, q] ⊆ ↑_C[A, p]; upward closure is monotone and idempotent, so ↑_C[A, q] ⊆ ↑_C[A, p]; cut with Σ. Nothing new is proved; the proof is shorter and citable.

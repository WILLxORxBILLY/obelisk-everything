# Can a distinction orient itself?

[Interactive 3D vector diagram](index.html) · [General proofs](Orientation.lean) · [Finite models](Examples.lean) · [Verification](check.log)

Start with a symmetric Boolean relationship B, silent at each diagonal. Hold B fixed. As in [self-bearing](../self-bearing/README.md), for an unspecified positive pair x,y let g(t) say exactly one of x,y sees t. The record M marks the original positive lines whose ends have different g values. Equivalently exactly one of four original entries differs from the other three. The record is indexed by the original positions. Relabeling all positions together preserves every claim. Neither the pair's names nor one value of g is supplied. If x,y were supplied, both would already be gold. No physical selection of this record follows from B.

Work inside one connected component. Lean expresses connectedness without a root. A Boolean function constant across each positive line must be constant throughout. On disconnected tables one may flip each component independently for unrestricted colorings. A positive pair's gold set lies in its own component. A nonempty mint pattern locates that component. Silent patterns across components need the [earlier analysis](../self-bearing/README.md#the-silent-matching-theorem).

## The Unoriented Division Theorem

By [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7), for arbitrary Boolean colorings on this fixed component a target is recoverable from M exactly when complementing the whole coloring leaves the target unchanged. Indeed any two compatible colorings agree everywhere or disagree everywhere since agreement propagates across every positive line. Thus M determines for every two positions whether they lie on the same side, including pairs with no positive line. See [relativeRecovery and invariant](Orientation.lean#L118). These are statements of logical determination. No transport or time is involved.

## The Four Endpoints Theorem

Restrict the possible colorings to actual disagreements. By [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7) recovery of every g fails exactly when there are two positive pairs such that **every position sees one or three of their four endpoints**. This is exactly the condition that the two gold sets are complements. The pairs cannot overlap because a shared endpoint would be gold for both. See [sameCut and obstruction](Orientation.lean#L12). For one record, check only generating pairs for that record. The theorem does not assume parity as a law. The odd counts enumerate the two ways exactly one pair can disagree at the position.

## The Mirror Theorem

On four mutually positive positions AB and CD give the same marked lines AC, AD, BC, BD. Swapping A with C and B with D preserves B and M while interchanging the two possible colorings. Even choosing a side in a way invariant under every symmetry of the record is impossible. See [mirror and noChoice](Orientation.lean#L92). The [earlier collision and one-bit proof](Self.lean#L103) applies directly to Obelisk.recovery_iff_constant_on_fibres.

## The Unequal Sides Theorem

Attach E only to A. The gold sets ABE and CD give the same marks. The sides are now distinguishable by size. Either side could still be the original disagreement. The size rule can pick a side but cannot recover the generating orientation by Obelisk.recovery_iff_constant_on_fibres. See [leaf](Examples.lean#L16). This separates lack of information from symmetry.

## The One Triangle Theorem

If some positive pair u,v has a bearer w, every position sees zero or two of u,v,w. Therefore every possible gold set meets that triangle evenly, by symmetry and cancellation of the answers for x,y. Its complement meets the triangle oddly. By Obelisk.recovery_iff_constant_on_fibres this determines **every** disagreement in the component. Existence is conditional. Nothing requires such a triangle.

Write R(t,u) for the already determined fact that t and u lie on different sides. Then

    g(t) = R(t,u) XOR R(t,v) XOR R(t,w).

Every qualifying triangle gives the same formula value. One can quantify over all such triangles without selecting any. See [single](Orientation.lean#L82) and [formula](Orientation.lean#L163). A triangle of positive edges alone does not suffice. In the diagram adding BE makes E the bearer for AB.

## The Odd Set Theorem

More generally any odd finite set seen evenly by every position fixes the orientation by the same argument. [orient](Orientation.lean#L70) even allows repeated entries. The condition is sufficient. In the complete six-point table every disagreement has size two and its complement has size four, so the four-endpoint obstruction cannot occur. No odd set works there. Every proper odd subset is seen entirely by an outside point. Canceling duplicates in an odd list reduces to this case. See [sixGood and noTriangle](Examples.lean).

Run `sh replay.sh` to compare copied sources and check six modules in Lean 4.36.0 with one job and warnings as errors. Run `node test.cjs` for all 36 selectable diagram cases. The simulated document checks data and numeric coordinates, not actual browser rendering. The SVG viewer is standalone. `make.py` regenerates it from the previous study.

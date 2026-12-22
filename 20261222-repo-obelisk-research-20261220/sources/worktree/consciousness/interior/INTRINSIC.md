# Can the participants themselves carry the witness?

[Lean proof](Intrinsic.lean) · [Enumeration](intrinsic.py) · [Replay](intrinsic.log) · [Earlier separate witness](WITNESS.md)

## What the participants already contain

In the alternating binary model take two existing ordered positive pairs A=(a,b) and C=(c,d). Their judgments are represented by y=a+b and q=c+d, with B(y,q)=1. Positive means B(a,b)=B(c,d)=1, equivalently B(a,y)=B(c,q)=1. The coordinates (y,a) used in Lean are losslessly equivalent to (a,b). Neither the sum nor an event flag needs a separate persistent slot.

Compare the first role in each pair against the other pair's judgment. Their disagreement is

    D = B(a,q) + B(c,y).

Exchanging the participants leaves D unchanged. Simultaneously reversing both internal role orders also leaves D unchanged. Reversing just one toggles it. If the first roles have the same charge value, positivity alone gives D=0. This is a structural restriction on the domain. The two role occurrences must be separately updatable, not an alias to the same writable cell. More generally any known initial D works. A concrete case using only the original triangle of charge values is A=(y+q,q) and C=(y+q,y). This does not create four roles from two bare charges.

## Fixed reversible update

Take the participant acted on as A. Use the same rule if C is acted on instead. The other participant supplies aggregate q. One use of control u updates A as follows, with addition meaning XOR.

    a' = T_u(a)       b' = T_u(b)
    z = a'+b'         g = T_z(q)+q
    A_new = (T_g(a'), T_g(b'))

All temporaries here are expressions in the participants and control. No condition tests an interruption bit. This is a mathematical reversible map, not a bound on the scratch space of any gate implementation. Since g=B(z,q)z, the second pair of turns either does nothing or exchanges the two updated constituents. Their sum stays z. Thus the inverse recomputes g from the output sum, undoes the two turns about g and undoes those about u. Both pairs stay positive. The two participants have different dynamical roles at a step, but no additional participant is assigned to watch them.

Apply this same update twice with the same control. Then

    y_final = y
    e = 1+B(T_u(y),q)
    a_final = a+e y
    b_final = b+e y
    D_final = D_initial + e.

The second participant is untouched. The two aggregate judgments return exactly on every possible probe. If the distinction temporarily disappeared, A's roles now carry each other's former values. Otherwise both original arrangements return. This holds for every control. The two control choices q and y+q realize both alternatives with active turns using values already available from the aggregates. The update rule, chosen action and interval boundary are granted. No law forcing this coupling or selecting an action was derived.

## Recovery and loss of the record

Apply [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) to the interruption bit. On the aligned domain D_initial=0 the final symmetric reading D determines the bit across all admissible starts (captured). No auxiliary symbol beyond the trivial alphabet is needed. A clean subsequent interval leaves the arrangements unchanged. Repetition with a second interruption toggles the bit back. In general it retains parity, not whether an interruption ever happened.

Here are three distinct obstructions, all using the same fibre criterion.

1. Reading only aggregates merges the two alternatives. Forgetting internal order also merges them, even with a known start. The minimum repair is two labels, attained by keeping D on the aligned domain (erased_min).
2. Allow arbitrary initial orientations. A clean history from (a,b) and an interrupted one from (b,a) produce identical ordered outputs (ambiguity). One retained initial D bit suffices and is necessary for this target. The unrestricted case has no universally readable record. More generally, in a finite fixed aggregate fibre, two reversible endpoint maps from that whole fibre to itself are permutations. Their images coincide. The earlier Witness.unprepared formalizes the resulting failure for surjective maps.
3. If the entire readable configuration must be identical to its initial state for both alternatives, the common reading cannot determine opposite events. Any exact repair needs two labels. This follows directly from erased_min.

## Why an anonymous comparison-only repair is hard

For two unordered positive pairs, restrict observation to internal pairings and those of linear combinations, with no external probes or coordinate equality tests. The 2×2 matrix of cross comparisons has odd weight since the aggregates pair to one. Up to swaps inside the pairs there are exactly two forms, one or three positive entries. With the two internal edges included, the four-role comparison matrix has binary rank four in the first case and two in the second. The finite checker verifies all eight labelled matrices.

Any update that preserves the span of the four charges preserves this rank. Indeed the four-role pairing matrix is the pullback of the form on that span along a surjection, so its rank is the rank of the restricted form. Reversible moves built by adding combinations of the current constituents, with an inverse of the same kind and no independent source, preserve the span. Hence in this model no such update can change the anonymous comparison type while restoring positive pairs and positive aggregate comparison. By Obelisk.recovery_iff_constant_on_fibres, two paths from the same start with opposing interruption bits cannot be distinguished by this type. Two labels are the minimum repair if an extra label can be retained. This paragraph is a written rank argument plus finite enumeration, not a Lean theorem about all possible anonymous protocols.

Run bash check.sh here. Lean checks the update, positive pairs, restoration, tag identity, symmetry, common-value case, decoding, collision and general two-label lower and upper bound. The replay groups the untouched pair by B(c,y) and checks both choices of control in dimensions 2,4,6.

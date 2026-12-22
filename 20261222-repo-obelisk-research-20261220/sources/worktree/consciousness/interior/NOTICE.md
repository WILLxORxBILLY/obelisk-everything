# Can an evaluator notice a distinction it did not possess?

[Formal proofs](Notice.lean) · [Exact tests](notice.py) · [Run log](notice.log) · [Earlier revision result](REVISION.md)

## The information needed at the time of recognition

Let R be everything accessible to the evaluator, p its binary forecast and a the actual answer to the same question. Recognition means reliably distinguishing the hit from the miss across possible histories. A device that always reports a miss is insufficient. Assume p is recoverable from R.

By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), recoverability of the error p+a from R is equivalent to recoverability of a. On every R fibre, p is fixed, so adding p permutes the two answers. This is exact_flag. In the false-negative case p=0, the error is literally a. If p is unavailable, the flag alone merges (0,1) with (1,0). The same theorem gives a minimum repair of two symbols for a on that domain, attained by retaining p.

If the later detector is a deterministic function of the earlier record alone, the earlier record already separates every history the detector can separate (closed). This is information availability, not proof that a feasible algorithm or separately named bit already existed. If two histories previously merged despite opposite answers, Obelisk.recovery_iff_constant_on_fibres requires at least two distinguishable input values on that fibre. One faithfully acquired bit suffices (new_min). This is an encoding bound, not an assumption that every environment provides a sensor.

## Native acquisition and disappearance

Hold the model m and probe q fixed with B(m,q)=0. Prepare a reference q and a working copy q. Let an external source y act on the working copy by its turn, yielding t=q+B(q,y)y. The evaluator compares t with the reference.

    B(t,q) = B(q,y)B(y,q) = B(y,q).

The first equality uses alternation. The second uses symmetry and binary arithmetic. A single incoming turn supplies the missing answer. Before the encounter the same local record admits y=m (zero) and a positive partner of q (one). During it the local comparison distinguishes these cases. A second identical turn restores the working copy. If nothing else persists locally, the histories merge again. The claims follow from Obelisk.recovery_iff_constant_on_fibres in incoming, reset and new_min. The local minimum repair for later recognition is one saved bit. This is conditional on access to the reference, the specified interaction and an accurate link between the source and the target fact. A raw t on a positive hit even determines y=t+q if raw coordinates are available.

## Does the returned charge repair the model?

On a miss B(y,q)=1, t=q+y. With q fixed, B(T_t(m),q)=B(m,y). Thus t corrects the answer exactly when y also pairs positively with m. Otherwise m pairs to zero with m,q,y and every linear combination of them. Every turn controlled inside that span fixes m. A sequence of such turns still fixes m because the available charges stay in the span. The claim concerns turning the model, not replacing it or correcting a report elsewhere.

## What if only comparisons are readable?

In the blocked case put U=i m+j q+k y and V=l m+r q+t y. Then B(U,V)=j t+k r. The profile is the same for all compatible y. Adaptive XOR, turn and comparison protocols started with these labelled roles also have identical transcripts, by induction on the common coefficient updates. Raw coordinate readout or independent probes would change the boundary.

By Obelisk.recovery_iff_constant_on_fibres, with the comparison profile as reading and source identity as target, the minimum auxiliary alphabet has one symbol per compatible source (source_min). For independent m,q in a nondegenerate finite binary space of dimension d, the two independent linear requirements B(m,y)=0 and B(y,q)=1 leave 2^(d−2) choices. Changing the first bit to one leaves the same number. In dimension six each of the two cases has 16 sources. Exactly identifying the source on the blocked domain requires four additional bits given comparison-only access. If the source were handed over as a raw vector this bound would not apply.

Run bash check.sh in this directory. Lean verifies the fibre results and the charge identities. The rank count and adaptive extension are written arguments. The native replay enumerates all sensors and all independent silent pairs in dimensions 2, 4 and 6 (there are no independent silent pairs in dimension 2).

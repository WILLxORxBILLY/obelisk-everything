# Does an existing distinction engage its entire class?

[Lean](ClassEncounter.lean) · [Full table check](classes.py) · [Replay log](check.log) · [Previous class experiment](Address.md)

## Three separate statements

Fix a binary comparison B and an observer signature s(p), the list of answers already available about candidate p. A class consists of all candidates with one attained signature.

1. A test already computed from s has a common answer across the class. This follows by substitution.
2. A further distinction between x and y might have a common answer across that class. Its witness bit at p is D(p) = B(x,p) XOR B(y,p). Commonality is a testable property of the table.
3. An encounter might actually involve every member. This refers to a realized participation set. A comparison table alone supplies no such set.

If a class is *defined* as the set of witnesses of a given distinction, every member witnesses it by definition. The stronger question is whether a distinction respects classes fixed independently, before the distinction is tested.

## When a distinction has an answer on the entire class

By [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7), with record s(p) and target D(p), a unique answer on each attained class exists exactly when D(p)=D(q) whenever s(p)=s(q). Thus for every pair x,y sharing a signature the necessary and sufficient condition is

    B(x,p) XOR B(y,p) XOR B(x,q) XOR B(y,q) = 0

whenever s(x)=s(y) and s(p)=s(q). Lean rectangles proves the equivalence. No sampling, member selection or simultaneous interaction is needed for this mathematical answer to exist. The pair x,y is held fixed. An observer without their identities or an appropriate readout does not thereby learn the answer.

This is not a theorem about every symmetric table. For inequality on four labels and reference 0, the class {1,2,3} contains probes 1 and 3. The pair 1,2 is distinguished by 1 but not by 3. The Obelisk fibre test therefore fails. One extra binary comparison with 3 separates 3 from 1,2 and repairs this particular target. Zero extra bits fail.

## The 512-charge result

Use the previous model x=(b,u,v), p=(c,r,t) with four-bit vectors and B(x,p)=b+c+u·t+r·v modulo two. The five named references 0,1,2,4,8 give a signature equivalent to (c,r). There are 32 classes of 16.

For x=(b,u,v) and y=(b,u,w) with identical reference readings,

    D(p) = r·(v+w).

The unnamed t disappears even if the two comparisons separately vary with t. Lean relative and relative_read prove this directly against the Obelisk theorem. For v different from w exactly eight of sixteen r give 1, each for both values of c. Consequently exactly 16 entire classes witness this distinction. The other 16 unanimously give zero.

Example with packed names 256b+16u+v. The rows 16,17 agree at the five references. The columns 272,273 agree there too.

| Target | Probe 272 | Probe 273 |
|---|---:|---:|
| 16 | 1 | 0 |
| 17 | 0 | 1 |
| Witness bit | 1 | 1 |

The other fourteen members of that probe class also give witness bit 1. The same probe must be used against both targets. Independent choices can spoil the cancellation.

For arbitrary x,y the witness bit is bₓ+bᵧ+(uₓ+uᵧ)·t+r·(vₓ+vᵧ). If uₓ=uᵧ every class is unanimous, even if the high bits differ. Otherwise every class splits eight to eight. By Obelisk.recovery_iff_constant_on_fibres the mixed case requires at least one supplementary bit for that specified pair. Comparing p with (0,uₓ+uᵧ,0) supplies c+(uₓ+uᵧ)·t, sufficient with the signature and the given pair. This assumes that extra test can be supplied.

The audit covers all 130,816 distinct unordered pairs. 7,936 give whole classes, and 122,880 split every class. The 3,840 pairs with identical signatures give 122,880 pair-class tests, including 61,440 unanimous witness classes. These last two counts are tests rather than distinct classes.

## When actual participation is all or none

Let E(p) denote participation in a specified event. By Obelisk.recovery_iff_constant_on_fibres the set of participants is a union of signature classes iff E is recoverable from s, for the fixed event. Lean saturation proves this. The following sufficient condition uses symmetry rather than assuming constancy on a class.

For a four-bit t define the involution

    Tₜ(c,r,w) = (c,r,w + (r·t)t).

These preserve B and the five reference names. They fix every earlier return (0,0,v) individually. For r nonzero, any member of the class (c,r) reaches any other in at most two such relabelings. For difference d with r·d=1 use T_d. Otherwise choose t with r·t=1 and use Tₜ followed by T_(t+d). No dynamical moves are implied by this argument.

If E(Tₜ p)=E(p) for each t, one participant forces all sixteen for r nonzero. Lean orbit_read and all_or_none prove this. It applies to 30 classes, including the four earlier unit-direction requests. For r=0 each member is fixed separately by the shifts. For these two classes the stated symmetry allows singletons. Even the full stabilizer of the five references fixes these members individually, as shown in [Access](Access.md).

Invariance must hold for the actual participation set, with the event context fixed. A law choosing one member uniformly at random is invariant in distribution yet selects just one. Also, a designated pair of targets need not be fixed by every shift. The relative-answer theorem does not guarantee the participation hypothesis.

## What remains free

All absent and all present are both invariant policies on the same class. One can restrict both policies to a requested class and leave everything outside it unchanged. All static facts about the charges agree. By Obelisk.recovery_iff_constant_on_fibres the common static record cannot determine which policy was realized. The two alternatives require at least two message values. A single activation bit suffices for that class under the all-or-none hypothesis. Lean static_collision, activation_cost and both_policies check this. This is a reporting cost. It gives no mechanism forcing the bit to be on.

## Verification

Run bash replay.sh here. The local test-address.sh compiles dependencies in a temporary subfolder. Lean 4.36.0 uses one job and warnings as errors against the existing v7 module read-only. The general equivalences, symmetry proof, activation bound and relative-answer formula are Lean results. The numerical counts and mixed-case repair are written deductions checked by enumeration.

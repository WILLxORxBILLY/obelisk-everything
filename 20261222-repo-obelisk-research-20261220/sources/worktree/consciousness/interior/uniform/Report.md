# The place where a direction survives

**Conditional yes.** On an infinite line, the same reversible interaction at every position can leave a record of temporal direction exactly where an encounter took place. A local reader can ask a question with no location parameter other than its own position.

> In which direction, if either, would I keep the capacity to distinguish self from other at every subsequent interaction?

For every translate and either reflection of the encounter below, the answer at the meeting is neither. At every nonzero age, exactly one site has exactly one preserving direction. Both are recoverable from seven adjacent sites in a single snapshot. Every other site eventually loses the distinction in both directions.

The construction gives a structured meeting a dynamical consequence. The position is absent from the law and reader. The shape is supplied in the input and the law was designed to sustain a record on that family. It does not generate a place from perfectly homogeneous data.

[Probe](Probe.lean) · [Kernel output](proof.log) · [Checks](verified.log) · [Native receipts](receipts) · [Source queries](sources)

## Precise question and assumptions

The state has the [two old bits](Reciprocal.lean#L58) at every integer site. The self and other probes give 1 ⊕ p and 1 on each wing, so p = 1 is the previous operational distinction. The bond contact d has a companion eᵢ = dᵢ ⊕ pᵢ ⊕ pᵢ₊₁. The two are interchanged by the old time reversal J. The seven-site observation at i is pᵢ and the six internal pairs (d,e). This is equivalent to all the p values and internal d values there, since successive p values are determined by d ⊕ e. There are no prepared storage registers, sign inputs, clocks, location labels, preferred temporal generators or objective functions. The update is synchronous. There is a spatial adjacency structure, a binary encoding, a special time-symmetric encounter and an unbounded exterior.

The target at each site is the pair of truth values

    Q(s,i,g) = [for every k ≥ 0, p at i in gᵏ(s) is 1],   g ∈ {F,F⁻¹}.

Either generator may be used repeatedly without disturbance. Arbitrary interventions, reversals in mid-test and recovery of the entire past are separate targets. The local decoder answers Q simultaneously for both possibilities at unknown age. Its output is never used by the update. The [guarded comparison](Reciprocal.lean#L254) connects the level bit to the prior probe semantics. [futureTests](Probe.lean#L223) uses ObeliskSearch.memory_iff directly for all continuations of the two preservation questions.

## What is impossible in the old family

In the previous [fixed-centre study](../retention/Report.md) the central address was supplied in the wiring. Remove it and translate the entire old input family. With p everywhere zero, a bond field s admits a proposed centre a exactly when

    s(2a−1−i) ⊕ s(i) = [i = a−1 or i = a]   for all i.

This characterization is proved in both directions in [inheritedFamily and isInherited](Probe.lean#L234). The field with a single 1 on bond 0 admits both 0 and 1. These two requests have identical complete physical states, hence identical trajectories under any fixed law. No future observations of the state can reveal which external interpretation was intended.

**There are at most two such centres.** For two centres a < b, composing their reflections gives a shift by 2(b−a). Its first mismatch with s, counting from the left, occurs at 2a−b−1. For a third centre c > b the corresponding first mismatch occurs at 2a−c−1. Applying the two shift differences in opposite orders would give different leftmost mismatches, although shifts commute. [translateBreak and noThree](Probe.lean#L259) prove this on arbitrary infinite tapes.

By [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), every adequate refinement has to separate the two claims about bond 0. One bit suffices globally. Give the smaller candidate rank zero and the larger rank one, using zero for a singleton. Return the candidate of the indicated rank. [centrePrice](Probe.lean#L308) proves both bounds for unrestricted access to the complete initial field. This is a mathematical decoder over attained records. It has no bounded-time local implementation assumed.

A separate obstruction holds for any translation-equivariant map and equivariant test. If the input has a nonzero spatial period, every location selected by the test has a distinct translated copy. This applies to every iterate, including perfectly homogeneous input. [noSelection](Probe.lean#L320)

## A single homogeneous reversible law

At every site compute the ten bits d from bond i−5 to i+4, low bit first. Let H be 1 when that word or its reversal is in

    19, 24, 25, 26, 27, 31, 48, 56, 91, 97, 101, 105, 147, 195, 225, 451.

Apply two simultaneous maps in sequence.

    G    pᵢ ← pᵢ ⊕ dᵢ₋₁ ⊕ dᵢ ⊕ H       d unchanged
    J    dᵢ ← dᵢ ⊕ pᵢ ⊕ pᵢ₊₁            p unchanged
    F = J ∘ G         F⁻¹ = G ∘ J         J F J = F⁻¹

Each map is an involution on **every field**, including all overlaps and off-pattern inputs. No agent selects a block or decides which overlapping candidate interacts first. F and its inverse commute with every translation and with site reflection pᵢ ↦ p₋ᵢ, dᵢ ↦ d₋ᵢ₋₁. [Proof](Probe.lean#L10)

Here d is the current bond layer and e the conjugate layer. Spatial reflection mirrors each separately. The previous travelling-channel convention also exchanged d and e when reflecting space. That combined operation reverses time for the new law. This distinction matters if carrying the construction into the old transport model.

### How the rule was obtained

I searched for a short cycle of symmetric binary site profiles W along with one escaping pulse. The desired active pattern determines the required flip at every site. I rejected cycles if two identical local words, including reflected copies, demanded different flips. The selected table changes the elementary adjacent-bond XOR only on those required exceptions and their mirrors. Other words retain the simple XOR. This is an engineered rule, with no claim of uniqueness or globally minimal update radius. [Search](minim.py) · [Consistency calculation](hunt.py) · [Regenerating the exceptions](field.py)

At the meeting set all p to zero and place the five nonzero bonds at offsets

    −4, −3, 0, 2, 3

from any integer a, or reflect all of them about a. This is an actual member of the old family. It sets b₀, b₂ and b₃ to 1 and the other digits to 0. Its reflection changes b₀. [permitted](Probe.lean#L394) checks the embedding. These two cases and all translations replace the old arbitrary infinite data stream. The outer pairs are genuine initial correlations. No information-free claim about the place of the meeting is intended.

### Exact solution

Set a = 0 and take the right-going case for writing the solution only. The four sets of sites where W is 1, in phase order, are

    {−3,3}    {−3,0,3}    {−3,−2,−1,1,2,3}    {−1,0,1}.

Write Wₙ for phase n modulo four, δₙ for a single bit at n and ∂W(i) = W(i) ⊕ W(i+1). For n ≥ 1 the actual solution is

    pₙ = Wₙ ⊕ Wₙ₋₁ ⊕ δₙ
    dₙ = ∂Wₙ ⊕ δₙ
    eₙ = dₙ₋₁.

The formula for d also holds at zero. The other temporal branch is J applied to this solution. W is a way of writing the proof. The update contains no phase or counter. [everyCell and rayStep](Probe.lean#L144) check all integer positions and all natural ages by reducing far positions to a lone pulse, late central neighbourhoods to four phases, and the remaining overlap to 306 exact cases. The solution is generated by iterating F or its inverse, by [advance and later](Probe.lean#L185).

The centre stays active because the central digit of W alternates. Every other fixed site is silent again at a sufficiently late layer 4m+1, when p has support only at 0 and 4m+1. Reversing back to the meeting makes all sites silent. Thus Q singles out exactly the centre and the outward branch, without any location label in the definition of Q. [intrinsic and detectorMeaning](Probe.lean#L464)

The two reflected preparations agree throughout any fixed radius k after n > k and on every subsequent outward observation. The flipped bit is still present outside, as shown by [departed and carriedAway](Probe.lean#L424). For the reversed branch apply J, which uses only internal p values on internal bonds. The whole field remains reversible. The initial handedness has escaped locally. The shape of the encounter and temporal direction leave local evidence.

## Minimum observation

At every site encode the six internal d bits from left to right as an integer D, low bit first. Encode e in the same order as E. Vote for F if D + 64E, or the code with both six-bit words reflected, belongs to

    786, 850, 1185, 2157, 2415, 2892, 3021.

Swap the rows to test F⁻¹. The vote is an exact decoder for Q on the specified trajectories. For an already identified centre at age at least four a much simpler test works. Compare d at the centre with e two bonds to its right. Equality selects F and difference selects F⁻¹. Both compared values change with the cycle. [twoContacts](Probe.lean#L440)

At ages +6 and −6, the inner four bonds in each row read 0110 and the centre is active. The seven-site rows are 001100 and 101101, interchanged under reversal. This gives a collision with opposite continuation answers at radius two. Every successful additional reading must separate it. Radius three supplies the decoder above. By [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), [radiusPrice](Probe.lean#L379) and [sharp](Probe.lean#L507) give an exact minimum of **one additional shell** among nested symmetric instantaneous neighbourhoods. This is a spatial radius bound. No universal bound on the number of arbitrary probes or on observers who may wait is implied.

## Two further deductions on the infinite line

These are written deductions from the rule and trajectory, with separate [finite tests](boundaries.py). They are outside the kernel claim.

**Two places can retain an arrow simultaneously.** Place two copies at least 16 sites apart, reflecting the left encounter so its pulse moves left and the other pulse moves right. Superpose by XOR. At any age the rightmost possible d bond of the left pattern is at most its centre plus 3. The leftmost d bond of the right pattern is at least its centre minus 4. The two supports therefore have separation at least 9 in bond indices. This holds for the conjugate e layer as well. A ten-bond input that intersects both supports can see only its two extreme bits. The kick on all four such words (0, 1, 512, 513) is zero. Hence G acts separately on the copies. J is linear, so the superposition evolves exactly as the two isolated solutions in either direction. Each six-bond reader sees at most one copy. At a late phase 4m+1 every fixed position except the two centres is silent. This proves that there are two genuine preserving sites. In the display the lower contact detail follows the left one.

**A unique global interpretation need not be locally certifiable.** Consider the separate task of recognising the unique reflection centre in the entire old finite-support family. For m nonzero bonds in such a field, the sum of their indices equals

    m a − (m−1)/2 − η,    η ∈ {0,1}.

Each reflected pair contributes 2a−1 and the remaining bond contributes a or a−1. Thus m > 1 determines a uniquely. Nevertheless, for any finite observation radius r and deadline H, keep the five-bond seed at zero, put another copy at a distant positive L, and put its reflection across zero on the left. This field has 15 nonzero bonds and unique centre zero. Compare a probe at zero in the isolated seed with a probe at L in this larger field. Their complete recentered observations up to H agree whenever L exceeds r + 6H + 9. The one-step update has radius at most six in either direction. The same bound accommodates mixed sequences with at most H steps. The global centre-membership answers differ. Applied to these two alternatives, Obelisk.recovery_iff_constant_on_fibres requires every sufficient tag to distinguish them. A single binary indication of the two global cases attains the information bound by projection. Extending the finite local deadline alone never suffices uniformly across this input class. This argument concerns the global geometric centre, not the local persistence theorem on the smaller family.

## Evidence and scope

The dependency chain is the imported comparison and reversal semantics, the two involutions, the infinite trajectory, the future criterion, and finally the observation bound. No local vote occurs in the state update. The proof audit is a self-review of the exact files identified in [SHA256SUMS](SHA256SUMS).

| Obligation | Evidence | Scope |
|---|---|---|
| Reversibility, translation, site reflection | [Lean](Probe.lean#L33) | Every infinite field |
| Exact answer at every site | [Lean](Probe.lean#L471) | All translates, either mirror, both temporal branches, all ages of the five-contact meeting |
| Sharp radius and rank bit | [Lean](Probe.lean#L308) | Separate local and global records |
| Dynamics on arbitrary small rings, charges and controls | [Iteration](field.log) | 1,364 ring states, 14,140 trajectory frames, 4,504 ordered charge updates |
| Native Boolean circuit | [Replay](engine_test.log) and [checked requests](receipts) | 1,024 kick words and 4,096 contact pairs in both directions. Local compiler minima apply to the supplied collision examples |
| Two copies and misleading copies | [Tests](boundaries.log) | Finite checks of the two written arguments above |
| Display | [Independent calculation](view.log) | Every displayed layer and input choice |

The [previous replay](prior.log) retains the finite recurrence, delayed participation, no-back-action recorder, entropy and reflection controls. [OPEN §66](../../../../obelisk-v7/OPEN.md#L4154) concerns absolute orientation by coarse entropy. [§26](../../../../obelisk-v7/OPEN.md#L3938) disallows inferring memory from composition. [STATUS](../../../../obelisk-v7/STATUS.md#L84) warns of delayed separation after identical reads. Here the generator and its inverse are equally admissible and the query asks which continuation preserves a specified charge distinction. No claim of stochastic indivisibility, subjective experience or an absolute future follows. A finite closed ring can recur. The infinite claim uses the unbounded line.

To reproduce from this directory use `bash queries.sh`, `bash prior.sh >prior.log` and `bash verify.sh`. The latter checks one local Probe with Lean 4.36.0, one worker and warnings as errors. It compares the output to [proof.log](proof.log) and audits all printed axioms. No Lake build is used. Native calculation is separate from the kernel. The first combined Boolean request exceeded the engine's structural size limit, so it was split into ten digest-checked batches without dropping any input.

**Remaining question.** Can independently propagating structures with no stationary record before contact produce the localized pattern dynamically? The present time-symmetric meeting has an oriented record on both sides. If one demands an entirely blank incoming history under the exact same reversal-fixed meeting, the reversed outgoing history already rules that out. A sharper test would allow a pair of distinct, time-reversed scattering histories under one law.

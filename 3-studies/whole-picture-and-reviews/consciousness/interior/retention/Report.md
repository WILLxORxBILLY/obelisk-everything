# A direction retained by changing contacts

**Verdict — possible under the inherited symmetric encounter.** Change the reversible interaction on seven existing sites. Every free bit of the previous experiment remains arbitrary. The two travelling pulses that depend on the first bit leave these sites. Every fixed finite prefix eventually becomes inaccessible there, even with unlimited further outward observations. A comparison of two changing contacts still identifies which continuation preserves the perspective, for either branch and every age after the encounter.

The supplied resource is a correlation already required by the [previous experiment](../arrow/Report.md). There is no fresh register, separate clock, initial direction flag or optimization criterion. The seven-site scattering law below is a designed example. No result here selects it uniquely. With the original law kept unchanged, even an arbitrarily large uninitialized reversible recorder with no back-action cannot do the job.

[Lean proofs](Probe.lean) · [Axioms](proof.log) · [Frozen replays](prior.log) · [Verification](verified.log) · [Native receipts](receipts) · [Display tests](view.log)

## The test

The underlying line carries the same two bits per site as [before](../reciprocal/Report.md). A wing sees its own centre with value 1 ⊕ p and the other centre with value 1. Both participants can distinguish the probes exactly when p = 1. The cross-wing contact d labels a bond. Compute the opposite moving contact eᵢ = dᵢ ⊕ pᵢ ⊕ pᵢ₊₁.

Call a continuation *preserving* at an active site if p there stays 1 on every successive undisturbed interaction. The target is the entire yes/no profile for the two choices of direction. On these histories there is exactly one such choice. This definition is a query about the dynamics. The dynamics never evaluate this query.

The observer sees p₀ and all internal d,e on the bonds of sites −3 through 3. This determines the other six levels by neighboring differences. There is no access to an earlier log, an outside clock or a comparison across the outermost bond. Reusable records include the entire future sequence of such observations along a specified continuation. Direction detection uses only the instantaneous values of two contacts and the active central level. The proof also uses ObeliskSearch.memory_iff for the guarded test family.

**Preparation.** At the single failed comparison the field is fixed by time reversal. All p are zero. The incoming and outgoing values on each bond coincide. Write the initial free sequence as b₀,b₁,… . The left and right contacts closest to the centre are (!b₀,b₀). At every further distance j+1 the contacts are (bⱼ,bⱼ). These are exactly the inputs of the previous [persistence classification](../arrow/Probe.lean#L105). [inherited](Probe.lean#L375) checks the identification. They include no prechosen value of any bⱼ. They have redundancy. Removing even this structure gives a different question.

## Why a separate unprepared recorder fails

Let M be any nonempty state space. Suppose a globally bijective extension leaves the complete original reversible evolution unchanged on projection. For each full field input the map on M must be a bijection. Injectivity is immediate. For surjectivity, lift a desired pair of outputs through the global inverse. The unique predecessor of the base field forces the correct input fibre.

Take any of the [opposite-branch collisions](../arrow/Probe.lean#L674) after the evidence has escaped. Choose any desired final device state z. On the two histories, use the respective inverse device evolutions to choose initial states that both end at z. Both are admissible when the device is completely unprepared. No local decoder can separate them. This includes infinite devices and histories that couple differently to each device state.

Against [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), any successful tag must separate every exhibited pair. One branch bit attains the binary information bound by projection. [auxiliary, dirtyFails, fibreBij](Probe.lean#L12) The lower bound explains why adding an unknown toggle does not suffice. The new experiment instead allows the interaction to change the outgoing data.

## One reversible meeting with no extra states

Use two mirrored bonds at distance j+1 to form

    Aⱼ = (d₋₁₋ⱼ, eⱼ)      Bⱼ = (e₋₁₋ⱼ, dⱼ).

Write D(x) = (x,x), X(x) = (x,!x). A core comprises p₀ and A₀,A₁,A₂ and B₀,B₁,B₂. This is exactly 13 independent bits, six pairs plus one level. Time reversal J exchanges the two triples. Spatial reflection exchanges the left and right entries of every pair. Exchanging the charge participants leaves all these contacts unchanged. Outside the core the original channels shift one place per step in opposite directions.

For a compact specification, write u = !b₀. Define two classes of configurations. The symbols below abbreviate the physical contacts.

    O(u,a,b)     p₀ = 0     A = B = ( X(u), D(a), D(b) )

    Q(a,b,c,z)   p₀ = 1     A = ( D(a),  D(a), D(b) )
                            B = ( D(!c), D(c), z ⊕ D(a ⊕ c) )

In Q, z is a pair of bits. Let x denote the next incoming exterior pair and y the pair emitted. Three exchanges define the nontrivial part of one permutation.

| Current core | x | Resulting core | y |
|---|---|---|---|
| O(u,a,b) | D(c) | Q(a,b,c,X(u)) | X(u ⊕ a ⊕ b) |
| Q(a,b,c,X(u)) | D(d) | Q(a,b,c,D(d)) | X(u) |
| Q(a,b,c,D(d)) | D(v) | Q(b,c,d,D(v)) | D(a) |

For each row (q,x) → (q′,y), pair (q,x) with (Jq′,y) by a transposition K. Leave unused ports fixed under K. Apply J to the resulting core. Thus the same rule sends (Jq′,y) to (Jq,x). These are local input patterns, with no step counter. The 80 pairs have disjoint endpoints. [Table, boundary invariant and involution](Probe.lean#L92)

**Locality.** Let Z(q) be the XOR of all six pairs plus D(p₀). Its two components are the levels at the two outermost sites, by telescoping the differences. Every exchange obeys Z(q) ⊕ x = Z(q′) ⊕ y. This gives exactly the level changes required at the two outer bonds while all exterior sites follow the old law. For example on the right yᵣ = e₃ ⊕ p₃ ⊕ p′₃ = d₃ ⊕ p₄ ⊕ p′₃, consistent with e′₃ = e₄ and the original p′₄. No distant reset or unbounded control is needed. The encoder and the finite charge-turn implementation use the same snapshot on both sides. [Executable implementation](scatter.py)

The complete inverse swaps the two channels, applies the same step and swaps back. This holds on **every** input, including off-pattern states. [undoStep, stepUndo, reversed, sameLaw](Probe.lean#L198) The marked region is spatially centred and is part of the supplied wiring. The exterior is unbounded, with simultaneous interaction layers. These choices are independent of the sign of time.

## What lasts and what leaves

At the first step in one chart the core is Q(b₁,b₂,b₃,X(!b₀)). At every distance n ≥ 2 it is exactly

    Q(bₙ₋₁, bₙ, bₙ₊₁, D(bₙ₊₂)).

On the other branch interchange A and B. The proof is induction on the last row of the permutation. [Trajectory](Probe.lean#L242) · [bit carried away](Probe.lean#L594)

The observer compares d₋₁ and d₋₂. Equality identifies the branch on which F continues to preserve the distinction. Inequality identifies the one on which F⁻¹ does. The spatially reflected pair of e values gives the same answer. Under time reversal the answer flips. There is no answer at the encounter. On one continuation the centre stays active forever. On the other it fails after exactly n steps. Every sign test on the preserving ray gives the same answer, even though each individual contact can vary. [retention and operational](Probe.lean#L310) · [guarded test](Probe.lean#L358)

After the second step the two outgoing mixed pairs are both outside. The second carries !b₀ exactly and moves another bond outward per step. The arrows therefore survive without retaining that input locally. In fact changing **any finite number** of early bits makes no difference to the entire local outward record once the last of them has passed. The result also holds for each fixed larger patch. At step n ≥ 3 the emitted pair is D(bₙ₋₂). Each extra exterior pair of bonds adds one earlier emitted value and one later incoming value once both exceptional pairs have passed. This last extension follows by shifting the queues.

## How much information has been displaced?

All the following minimum-repair claims use Obelisk.recovery_iff_constant_on_fibres directly.

* **Sign from level alone.** Every positive-age central level is 1 in either direction. Every adequate tag must separate opposite branches. One equality comparison attains the exact one-bit price, even at unknown age. [oneBit](Probe.lean#L614)
* **Whole preparation at fixed n ≥ 2.** Two complete outward records agree exactly if branch and suffix bₙ₋₁,bₙ,… agree. Read the branch from the comparison, then the first A value on the corresponding chart at each step. Prepend the missing n−1 bits to obtain the whole preparation and hence every counterfactual response. Every tag must be injective on all 2^(n−1) prefixes for each fixed suffix. [blindToPrefix and completeRepair](Probe.lean#L390)
* **Relative cost.** At fixed n ≥ 3 with branch known, the old seven-site outward record yielded the suffix starting at n−3. The new one starts at n−1. Exactly the two bits at positions n−3 and n−2 restore the old outward record. Varying them while fixing the rest gives a four-way collision even under unlimited outward reads. [watchCost](Probe.lean#L562)

### Why the two-bit cost is sharp for the instantaneous six-bit target

Fix an age n ≥ 4. Vary the six old inner data bits bₙ₋₃ through bₙ₊₂ freely, fixing the remaining context up to reversal and reflection. The initial b₀ is the only datum that changes under spatial reflection. Once this handedness has completely escaped a reflection-equivariant patch, its current configuration is fixed by reflection. Hence every mirrored pair is equal within itself. With the perspective active there are just two binary triples, A and B. A reversal interchanges them.

Of 64 such configurations, 8 have A = B and cannot have a definite direction. The remaining 56 give **28 reversal pairs**. Five independent binary inputs would require 32 pairs. Thus four whole independent bits are the maximum for exact storage together with either sign. This is a bound on present, reflection-fixed, active, seven-site encodings. It does not bound all possible histories, dynamical codes with extra probes, or observers retaining an additional spatial reference.

A direct digit bound uses an arbitrary sign-readable code and an arbitrary supplementary tag to recover both the sign and six data bits. Recovery forces an injection of 128 inputs into non-diagonal code and tag pairs. A binary tag fails. Two binary digits attain the bound with the explicit Q code, by restoring the earliest two bits. The proof distinguishes a minimum in binary digits from a minimum over arbitrary alphabets. The specific sliding code has fibres of size four. [Cardinality bound and decoder](Probe.lean#L453) · [every six-bit input occurs](Probe.lean#L543)

## Audit and limits

This is a self-review of the linked proof and computations. The kernel establishes the all-input scattering identities, exact trajectories, guarded continuation queries, local recovery bounds and countermodel. The correspondence to the original line uses the written change of coordinates and the boundary invariant. The physical six-charge implementation is separately checked by finite replay. The axiom audit admits only propext, Classical.choice and Quot.sound.

[Earlier fixtures](prior.log) retain the reversible relay, finite recurrence, entropy, opposite-branch and preparation counterexamples. [OPEN §66](../../../../obelisk-v7/OPEN.md#L4154) still precludes using coarse entropy to choose an absolute generator. [§26](../../../../obelisk-v7/OPEN.md#L3938) does not infer memory from a composition rule. Here retention is checked along actual iterates. [STATUS](../../../../obelisk-v7/STATUS.md#L84) motivates comparing all subsequent observations.

[Full finite table](scatter.log) covers all 32,768 input ports including the 32,608 fixed by K. [Native engine](chip.log) checks both directions of each promised-domain circuit and the comparison, with SHA-256 replays. The local compiler checks the finite minima. It does not certify the infinite trajectory. Run `bash prior.sh`, `bash verify.sh` and `python3 -B inspect_view.py` from this folder. No Lake build.

**Open.** Can a spatially uniform reversible rule, applied identically at every site, make the encounter itself locate the place where orientation should persist? The present construction still supplies that place and the routing law. It establishes neither an absolute future nor a subjective experience of one.

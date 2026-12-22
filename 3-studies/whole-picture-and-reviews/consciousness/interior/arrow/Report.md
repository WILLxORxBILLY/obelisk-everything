# Which way does information leave a perspective?

**Verdict for the claim that preservation alone suffices — refuted.** A reversible relationship can have a permanent self–other distinction with indistinguishable directions. Even its entire history of success and failure can leave the two directions informationally incomparable. There is a conditional positive result for the [earlier reversible charge system](../reciprocal/Report.md). For a symmetric encounter followed on both sides by continuous distinction, the direction of diminishing local access is intrinsic to each branch. The two arrows point away from the encounter.

The sharp result is a limit on who can read that arrow. Suppose an observer can see all the internal bonds of a patch of radius r ≥ 1. Let n ≥ 1 be the number of interactions separating the present from the encounter. The observer is given neither the sign nor the number. Hold n fixed when comparing the number of indistinguishable preparations.

| Test | r ≥ n | r < n |
|---|---|---|
| Can the present patch tell which way continues to preserve the distinction? | Yes | Every reading also occurs on the other branch |
| Does the entire outward record determine the inward record on that branch? | Yes | No |
| How many preparations share one full outward record? | 1 | 2^(n−r) |
| How many extra bits recover the inward record at that n? | 0 | n−r |

The [two equivalences](Probe.lean#L722) and [opposite-branch construction](Probe.lean#L674) are kernel checked. A single inward record means the whole sequence of local readings on that continuation. The columns must be read together. There is no radius at which a strict loss has occurred and the present patch can identify its direction on these inputs.

## Supplied structure and operations

Use the earlier infinite line, synchronous layers and simultaneous reversible update. A site has two interchangeable groups of three charges. A wing gives response 1 to the other centre and 1 ⊕ p to its own. Thus p = 1 means the wing can discriminate the two probes. Both participants have this ability. A second comparison, d, between opposite wings is wired as a bond to the next site. The [six-charge construction](../reciprocal/Report.md#the-charge-calculation) supplies these readings. The opposite moving contact is computed by eᵢ = dᵢ ⊕ pᵢ ⊕ pᵢ₊₁. It requires the adjacent level.

    F sends dᵢ to position i+1 and eᵢ to position i−1.
    p′ᵢ = pᵢ ⊕ dᵢ₋₁ ⊕ eᵢ.
    J keeps p and exchanges d and e. JF = F⁻¹J.

F and F⁻¹ name the two possible continuations. Reversing this naming exchanges all branch labels. Distances count layers of interaction. There is no clock register, sequential choice of participant, utility or rule for protecting a perspective.

The reader is anchored at site 0. The record is its central p and the pairs (dᵢ,eᵢ) on −r ≤ i < r. This is equivalent to p on sites −r through r and d on all internal bonds, since adjacent p values differ by dᵢ ⊕ eᵢ. This sensor is closed under J. It excludes dᵣ on the outward bond to site r+1. Giving the reader that additional contact changes the problem. The code checks the boundary explicitly. Allowed queries include any passive reading inside that patch at any later step along a single specified continuation, with no retained earlier log, interventions, chasing a pulse or switching directions. All tests can be posed on the bit profile via [the irredundant-edge construction](Probe.lean#L455) using ObeliskSearch.memory_iff. [twoPaths](Probe.lean#L627) ties the two sequences to actual iterates of the same field.

## The special event and what persistence forces

Condition on histories with one encounter at which the central probe fails, and success at every other layer in both directions. Require the **complete configuration at that encounter** to be fixed by J. The encounter is identified by its unique local failure. Naming it 0 adds no preferred ray. The existence and symmetry of this event are premises.

J symmetry gives d = e, which makes all adjacent p values equal. Central failure therefore forces the whole p slice blank. This [deduction](Probe.lean#L648) removes a separately specified blank background. Write S for the cross-contacts at that slice. Direct iteration gives dᵢ(t) = S(i−t), eᵢ(t) = S(i+t). Hence

    p₀(t+1) ⊕ p₀(t) = S(−1−t) ⊕ S(t).

The first step must turn the distinction on and all further steps must keep it on. Precisely the following S work for arbitrary sequences b of bits.

    S(j) = bⱼ                                    for j ≥ 0
    S(−1−j) = bⱼ ⊕ [j=0]                         for j ≥ 0

The closest pair disagrees. Every further pair agrees. **Agreement preserves the perspective and leaves one independent choice per pair.** This is an algebraic freedom without a probability distribution. The b sequence parameterizes present charge arrangements. No past is independently stored. [Both directions of the classification](Probe.lean#L91)

## A test from the current contacts

For the kth pair of bonds at distance k+1 from the centre, compute two differences from the same snapshot.

    C₊(k) = d₋₁₋ₖ ⊕ eₖ
    C₋(k) = e₋₁₋ₖ ⊕ dₖ

[For any field](Probe.lean#L533) each equals the change in the central p between steps k and k+1 along its candidate ray. No preparation is needed for this identity. In the classified histories, test the two directions together at successive distances. The first unequal pair occurs at distance n in exactly the direction toward the failure. The other direction preserves the perspective. Swapping time labels swaps the two tests. Reflecting space merely swaps the two inputs to each XOR. The test requires an increasing spatial reach if n is unbounded. It never takes a timestamp as input. [Exact detection radius](Probe.lean#L186)

At r < n, take another preparation whose first 2n free bits are in reverse order. Give its remaining bits any values. At the opposite time the complete patch coincides. This works for every b, including a nonuniform patch. Against [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean), any supplement must separate each exhibited pair, and one branch bit suffices by projection. [everySignRepair](Probe.lean#L689) This is a lower bound on inference from the present. It says nothing against a sensor which can wait for a failure or remember the event.

## The price of recovering the other continuation

Take t = n > 0 and n = r+m. The other branch follows by exchanging d and e. At step k outward, the left boundary e₋ᵣ gives bₘ₊ₖ. Every other reading is computed from this same suffix, plus the fact of whether m = 0. At m = 0 the exceptional central pair is just visible. On the inward continuation the central failure appears exactly at step n. At step n+r+j, d₋ᵣ gives bⱼ. Thus it decodes the whole preparation even when age is unknown. [Outward fibres](Probe.lean#L298) · [inward decoder](Probe.lean#L269)

* **Fixed n.** Against Obelisk.recovery_iff_constant_on_fibres, for every fixed suffix an adequate tag must distinguish all words of length m that could precede it. The missing prefix attains the bound. Concatenate it with the read suffix, then simulate the inward branch. [Exact tag criterion](Probe.lean#L343) · [arbitrary-alphabet lower bound](Probe.lean#L368). Each further step beyond the radius removes exactly one free bit from recoverability. The same information remains in the full field. For n < r one can ignore excess bonds and use the n-radius decoder.
* **Unknown n ≥ r.** Even fixing one suffix, all nonempty finite prefixes of every length collide on the outward record. Against the same theorem a tag must distinguish that entire countably infinite family. A finite word with its length supplies the age offset and the bits, attaining the bound. The empty word is detectable at the radius threshold. [Decoder](Probe.lean#L395) · [necessity](Probe.lean#L415). A fixed-age count is not the price for an observer who has no age information.
* **Direction of inclusion.** At a fixed branch, the inward record recovers the outward one, since it gives both the preparation and the offset. At m > 0 the converse fails. This defines the branch-relative information arrow by strict inclusion of recoverable distinctions. Tail truncation alone cannot establish it. The critical fact is the comparison with the opposite ray at the very same event.

## Adversarial checks and scope

1. **No global orientation.** On any reversal-closed class with interchangeable records, recovery of one named direction from the other implies the converse by applying reversal to both inputs. [noPreferred and unconditioned](Probe.lean#L472) apply this to the full field. At a J-fixed meeting a time-odd Boolean choice would have to equal its complement. The active uniform field p = 1, d = 0 stays fixed forever. These facts refute a universal selection of time direction.
2. **Keep every comparison, remove joint symmetry at the failure.** Pick any desired central history q(t) and independent binary function a. Put Aᵢ = a(t−i), Bᵢ = a(t+i) ⊕ q(t+i). Set pᵢ = Aᵢ ⊕ Bᵢ and dᵢ = Aᵢ ⊕ Aᵢ₊₁. This obeys the original reversible law with p₀(t) = q(t) identically. Put one optional pulse in a at t+r+1 or t−r−1. The opposite continuation never reads it. The chosen one reads it directly at step r+1. Against Obelisk.recovery_iff_constant_on_fibres each two-input problem requires exactly one bit, attained by the pulse value. Both directions can therefore miss different data for the same q, even q(t) = [t ≠ 0]. [Realization](Probe.lean#L545) · [both collisions and repairs](Probe.lean#L581)
3. **Earlier obstruction.** [OPEN §66](../../../../obelisk-v7/OPEN.md#L4154) shows coarse entropy can rise both ways from a block-flat preparation. [STATUS](../../../../obelisk-v7/STATUS.md#L84) records a reversible relay with delayed discrimination. The current result concerns exact recovery for two continuations, with a correlated encounter and a specified bond sensor. It claims neither a sign of the generator nor a thermodynamic law. The [prior replay](fixtures.log) includes the relay and detailed-balance tests. The four-state control in [access.py](access.py) also checks the two-way entropy obstruction.

## Evidence and remaining question

This is a self-review of the local [Probe.lean](Probe.lean), [printed axioms](proof.log) and [replay log](audit.log). The 65 new theorems use Lean 4.36.0, one job and warnings as errors. [Independent iteration](access.log) checks the sensor, six-charge steps and adversaries. [Native engine and compiler](circuits.log) test the XOR circuit with no sign or age input and the finite repair minima. [Requests and receipts](receipts) retain SHA-256 replays. These computations have finite scope. The Lean arguments quantify over arbitrary sequences, ages and radii. The visual is checked separately in [display audit](scene.log). To reproduce, run `bash replay.sh`, `bash audit.sh` and `python3 -B scene.py` here. No Lake build is used.

**Open.** Can the same interactions that let the observer identify the preserving direction while the failure is still in reach retain that single distinction after it passes out of reach? A one-bit tag is sufficient as data. Producing it reversibly inside the relationship, with no initially marked memory and no directional write rule, is a separate dynamical claim. Nothing here entails felt time, valence or a wish to persist.

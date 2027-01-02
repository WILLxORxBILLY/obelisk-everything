# What the original axiom forces

[Compare the two machines](index.html) · [Four short trials](Short.md) · [Composition, ports and identity](Composition.md) · [Checks and replay](Checks.md) · [Previous boundary experiment](../reference/README.md)

**The original distinction leaves the law of successive encounters open.** Even with the same exchange operation, three persistent registers, the same visible movements and the same individual repeats, one implementation commutes and the other gives the quaternion law. The decisive question is what happens when the *combined* movement is repeated.

There is an exact result without assuming a state count, sign, group, inverse, spatial order of sites or quantum representation. It needs two repeatable interventions, tests of what happens next, and an extra law for how repetitions fit together. It recovers a common identity for *effects*. Access to the same past *occurrence* across different tests is a stronger requirement.

## Which starting point?

I kept the [original statements](../../axiom-backend/EVIDENCE.md) separate. “1. positivity exists” does not specify a time evolution. “it is just charge and otherness” can give a distinction, and “the dualities emerge” leaves the exchanges to be derived. The [field and boundary primitives](../../../obelisk-v7/core/Obelisk/Primitives.lean) constrain admissible points and setpoints. None of those static clauses prescribes how a second encounter acts on the first. Keep the entire static model fixed and extend it by any of the following trial rules. Their incompatible answers disprove entailment under this reading.

* A device remembers the most recent letter. A and B differ, but AA and BA have identical futures. This destroys persistence even with a durable current value.
* On three states read the state itself, start at 0, let A exchange 1 and 2 and let B cycle 0 to 1 to 2 to 0. Both actions are reversible. Idle and A agree at the start and forever afterward under a common continuation. B and BA differ. Agreement at the start fails to identify a reusable block.
* The two [port implementations](Composition.md) give the stronger collision even when both persistence and reusable blocks are granted.

I also tested the [separate wording](../../Otherness-Foundations-2148/history/Lineage.md) “the axiom is the algebra. y = binary x sign”. A data type leaves the product open. If this means the *entire* [signed multiplication rule](../../../obelisk-v7/core/Obelisk/Readings/BinarySign.lean), the full action is injective and the product is associative. Even then, which two actions overlap oddly remains decisive. These readings are different assumptions. I have no proof that the historical formulations are equivalent.

## The experiment

Supply two instructions A and B with stable meanings across trials, a common preparation, every finite word including idle $\epsilon$, and a deterministic reading $d(w)$ in any set. Apply letters from left to right. Arbitrary prefixes are preparations. Arbitrary suffixes, including stopping now, are the allowed future observations. No ability to edit a prior word is assumed.

Define $F(u)(t)=d(ut)$. Write $u\sim v$ when $F(u)=F(v)$. The minimal reusable record for predicting all later answers is $F$. By [Obelisk recovery](../../../obelisk-v7/core/Obelisk/Recovery.lean), a record $r$ suffices precisely when every equality $r(u)=r(v)$ implies $u\sim v$. The decoder takes the future of any matching representative.

* **Persistence** means that a common next letter never merges two different futures. Equivalently, $us\sim vs$ implies $u\sim v$ for every common suffix $s$.
* **Shared identity of effects** means that $u\sim v$ implies $pu\sim pv$ for every preparation $p$. This is exactly when the attained records themselves have a product $F(u)F(v)=F(uv)$. Necessity follows by multiplying on the left. For sufficiency replace the first factor by right invariance, which holds by definition, and the second by the stated condition. The product is unique, associative and has unit $F(\epsilon)$ by concatenation. [Lean](Probe.lean#L313)
* **Excluding every commuting implementation** in this unrestricted experiment requires and suffices that $d(pABt)\ne d(pBAt)$ for some $p,t$. If there is no such witness, adjacent swaps sort every word without changing its reading. Store the two letter counts, increment the corresponding count and read the sorted word. This is a commuting realization. The stronger question below asks exactly what produces the *particular* noncommuting law of the squared crossings.

## Three tests that force the entire law

**Theorem** · [Lean statement and proof](Probe.lean#L390) · [Axiom report](Probe.log)

| Additional condition | Meaning in trials |
|---|---|
| D · common double | For every preparation $p$, $pAA\sim pBB\sim pABAB$. |
| R · return | For some word $w$, $wAA\sim\epsilon$. |
| L · detectable change | $AA\not\sim\epsilon$. Equivalently some common continuation distinguishes them. |

**D, R and L hold if and only if two words have the same future exactly when their quaternion products agree**, with $A\mapsto i$ and $B\mapsto j$. In particular there are exactly eight distinct futures. Under D alone, **R is equivalent to persistence**. D and R already imply a well-defined product on records. With those two in place, L is equivalent to detecting order. A detector may have just two outputs.

These additions are operational equalities, a return and one detectable inequality. D compares three repetitions without referring to a sign or comparing AB against BA. D is substantive. It is not implied by the mere existence of a difference. R asks for the start to be reproducible by some history ending in AA. It does not name an inverse. The uniqueness statement concerns this target and trial language. Other noncommuting laws are possible.

### Proof

1. Put $z=AA$. In contextual equations D says $z=BB=ABAB$. Thus $z$ slides past either letter, using $AA$ for A and $BB$ for B. Also $zBAB=A(ABAB)=Az=zA$, and $zABA=ABA z=ABABB=zB$. All equalities here are legal inside arbitrary preparations and continuations.
2. By R every history $p$ has the same future as $wzp\sim wpz$. Thus both equations from step 1 apply at every reachable future. We obtain the two contextual equations **W**, $ABA=B$ and $BAB=A$. Alternatively, persistence alone lets us slide $z$ to the right and cancel it, again giving W. [Lean sliding and cancellation](Probe.lean#L340)
3. Under W, $ABAB$ reduces either to $BB$ or to $AA$. Similarly $BABA=AA$. The common double $z$ is central and $z=(ABA)^2=ABzBA=z^3$. Also $A=BAB=BA(ABA)=BzBA=z^2A$ and symmetrically $B=z^2B$. Hence $e=z^2$ acts as an identity on **all nonempty words**. On those words A and B have inverses $zA,zB$ and $BA=zAB$ by multiplying $ABA=B$ on the left by $zA$. The eight possibilities are $e,A,B,AB,z,zA,zB,BA$. Quaternions realize all eight and obey the equations. The kernel proof verifies the rewrites directly and uses induction over arbitrary word lengths.
4. The empty word requires care. After any first move, idle and $e$ agree by step 3. Their futures coincide precisely when the single reading **I**, $d(\epsilon)=d(AAAA)$, agrees. R gives this since $wz$ is nonempty and $wze\sim wz$. Persistence also gives it by cancelling a first move. Conversely, with W and I, appending three more copies undoes any next letter on futures. And $w=AA$ witnesses R. This proves [R iff persistence under D](Probe.lean#L408).
5. Any merger of distinct quaternion codes forces $e\sim z$. Multiply the pair on the right by the inverse of its first member to obtain $e\sim g\ne e$ in code notation. Either $g=z$ or $g^2=z$, in which case a second right multiplication gives $g\sim z$. L excludes this. Conversely the full quaternion record immediately implies D, R and L. Since every code is attained, [eight records are necessary](Probe.lean). They suffice by multiplying the code by the suffix and reading a fixed representative of that result. Over the four visible parity pairs this costs exactly one further binary digit.

Two refinements are useful when R fails. W alone forces a product even for an exceptional idle reading. On nonempty histories, a merger either never identifies distinct codes or identifies every opposite pair by step 5. In the latter case multiplying on the left differs from multiplying on the right by at most the central sign, so equivalence respects prefixes. For arbitrary histories append $AAAA$ to both before using this argument, since a nonempty prefix always lands in the eight-code part. Further, under W, detectable order is equivalent to $AAAA\not\sim AA$ even if idle is exceptional. [Lean proofs of both refinements](Probe.lean)

### What fails if a condition is removed?

| Removed | Witness retaining the others | Failure |
|---|---|---|
| D | The commuting $C_4\times C_2$ model below with a detector of the identity. Both individual doubles still agree. | $ABAB$ returns while $AA$ changes the state. |
| R | Run the quaternion identity detector on nonempty words, with idle alone assigned 0 instead of 1. L holds using suffix AA. | Nine futures. Idle differs from $AAAA$ and immediately merges with it after either letter. |
| L | Read just the two parities, or test whether both vanish. | Four futures. A and B remain different but commute. |

Even the two comparisons in D do separate work. If only $AA=BB$ is imposed, the first row survives. If only $AA=ABAB$ is imposed, take a cyclic group of order four generated by A and take B to act identically. Both examples have R and L. If distinct nontrivial actions are desired in the second example, use independent generators of orders four and two in $C_4\times C_2$.

## Cost of testing the law

With D and R established, [four short comparisons](Short.md) decide L. The same suffixes applied after AB and BA test order directly. The longest trial has four moves, and the identity detector proves this length necessary in the worst case.

For the [two-slot experiment](Composition.md) the one missing test is whether $ABAB$ changes the starting slot. A single binary answer is optimal. Without that prior structure a finite trial list cannot certify D or W for arbitrary devices. Modify the reading of one sufficiently long word ending in ABA, leaving its shorter replacement and every tested word unchanged.

With W promised, decide the full theorem by comparing idle with $AAAA$ and the four representative pairs $(e,z),(A,zA),(B,zB),(AB,BA)$. Require the first agreement and at least one disagreement among the last four. The four pairs exhaust all ways a common suffix can distinguish $e$ from $z$. **Five equality probes are optimal in the worst case**, even adaptively. Restrict to binary sensors with the first four positive representatives all reading zero. This leaves five free bits including idle. Exactly 15 of the 32 assignments pass. Each equality imposes an affine constraint on these bits. Every nonempty decision leaf of depth below five has even size, incompatible with 15 accepting assignments. The [native solver](native.log) independently checks the fixed comparisons up to global complement.

The sign in this study is a distinction accessible to the admitted future tests. If a physical readout identifies both signs forever, L fails even when the underlying operations anticommute. Neither an absolute phase standard nor access to past crossings has been derived.
